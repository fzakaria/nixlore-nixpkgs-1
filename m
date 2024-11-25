From: "cafrays" <cafrays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Step-CA systemd is using wrong user
Date: Mon, 25 Nov 2024 18:54:20 +0000
Message-ID: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076
X-GitHub-Login: cafrays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Unable to get Step-CA to run via SystemD
`Nov 25 13:36:43 StepCA step-ca[36518]: Error opening database of Type badgerv2: error opening Badger database: Invalid Dir: "/root/.step/db": stat /root/.step/db: permission denied`

## Steps To Reproduce
Package installed from nix store
nixos https://nixos.org/channels/nixos-24.05
```
step-ca --version
Smallstep CA/0.26.2 (linux/amd64)
Release Date: 2024-11-25 18:41 UTC
```
Steps to reproduce the behavior:

1. Install package
2. Fails to build due to error above.

## Expected behavior
Step-ca to be able to run from systemd.

## Screenshots
```
[root@StepCA:/]# cat /etc/systemd/system/step-ca.service
[Unit]
Description=step-ca service
Documentation=https://smallstep.com/docs/step-ca
Documentation=https://smallstep.com/docs/step-ca/certificate-authority-server-production
After=network-online.target
Wants=network-online.target
StartLimitIntervalSec=30
StartLimitBurst=3
ConditionFileNotEmpty=/etc/step-ca/config/ca.json
ConditionFileNotEmpty=/etc/step-ca/password.txt

[Service]
Type=simple
User=step <<<<<<<<<<<< should be step-ca
Group=step <<<<<<<<<<<< should be step-ca
Environment=STEPPATH=/etc/step-ca
WorkingDirectory=/etc/step-ca
ExecStart=/usr/bin/step-ca config/ca.json --password-file password.txt
ExecReload=/nix/store/hazsx60lrysd393fw7z7vpy4g6gn4acd-coreutils-9.5/bin/kill --signal HUP $MAINPID
Restart=on-failure
RestartSec=5
TimeoutStopSec=30
StartLimitInterval=30
StartLimitBurst=3

; Process capabilities & privileges
AmbientCapabilities=CAP_NET_BIND_SERVICE
CapabilityBoundingSet=CAP_NET_BIND_SERVICE
SecureBits=keep-caps
NoNewPrivileges=yes

; Sandboxing
; This sandboxing works with YubiKey PIV (via pcscd HTTP API), but it is likely
; too restrictive for PKCS#11 HSMs.
;
; NOTE: Comment out the rest of this section for troubleshooting.
ProtectSystem=full
ProtectHome=true
RestrictNamespaces=true
RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6
PrivateTmp=true
ProtectClock=true
ProtectControlGroups=true
ProtectKernelTunables=true
ProtectKernelLogs=true
ProtectKernelModules=true
LockPersonality=true
RestrictSUIDSGID=true
RemoveIPC=true
RestrictRealtime=true
PrivateDevices=true
SystemCallFilter=@system-service
SystemCallArchitectures=native
MemoryDenyWriteExecute=true
ReadWriteDirectories=/etc/step-ca/db

[Install]
WantedBy=multi-user.target

[root@StepCA:/]# id step
id: ‘step’: no such user

[root@StepCA:/]# id step-ca
uid=995(step-ca) gid=994(step-ca) groups=994(step-ca)
```
## Additional context
Module shows step-ca user should be used.
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/security/step-ca.nix
```
serviceConfig = {
          User = "step-ca";
          Group = "step-ca";
          UMask = "0077";
          Environment = "HOME=%S/step-ca";
          WorkingDirectory = ""; # override upstream
          ReadWritePaths = ""; # override upstream

          # LocalCredential handles file permission problems arising from the use of DynamicUser.
          LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}";

          ExecStart = [
            "" # override upstream
            "${cfg.package}/bin/step-ca /etc/smallstep/ca.json --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
          ];
```
## Metadata

## Notify maintainers
@CMCDragonkai
@mohe2015
@techknowlogick

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359076
