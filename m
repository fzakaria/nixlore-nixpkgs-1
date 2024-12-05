From: "cafrays" <cafrays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Thu, 05 Dec 2024 22:59:41 +0000
Message-ID: <359076.c2521657157@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2521657157
X-GitHub-Login: cafrays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 Thank you for you update. I understand and appreciate the work that you guys do.  See the info requested below.
```
# /etc/systemd/system/step-ca.service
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
User=step
Group=step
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

# /nix/store/i5i4wmsi4l8378r1b50a1awqyjjxqa4d-system-units/step-ca.service.d/overrides.conf
[Unit]
ConditionFileNotEmpty=
X-Restart-Triggers=/nix/store/kra2pkbm8zkvfz1qvvy81995pmzx93lx-X-Restart-Triggers-step-ca

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/mx2if4r09wl1gbccnw3aby1y4sb4dx54-glibc-locales-2.39-52/lib/locale/locale-archive"
Environment="PATH=/nix/store/hazsx60lrysd393fw7z7vpy4g6gn4acd-coreutils-9.5/bin:/nix/store/749gm6fvnqph38vpg8b0jy6imxhq5bbf-findutils-4.9.0/bin:/nix/store/da0r6y8bzs9jn9d3p1mmv0vxmi1d80ab-gnugrep-3.11/bin:/nix/store/gi25l7za3bwy9havx02p7s201z0iykgk-gnus>
Environment="TZDIR=/nix/store/9kcxc7476dghdz3rpfi32mz0pzclsxbj-tzdata-2024b/share/zoneinfo"
DynamicUser=true
Environment=HOME=%S/step-ca
ExecStart=
ExecStart=/nix/store/5dk6c6ahfwqh5jfbxdskzlqcxajanbsy-step-ca-0.26.2/bin/step-ca /etc/smallstep/ca.json --password-file ${CREDENTIALS_DIRECTORY}/intermediate_password
Group=step-ca
LoadCredential=intermediate_password:/home/step/.step/secrets/smallstep_int_passwd
ReadWritePaths=
StateDirectory=step-ca
UMask=0077
User=step-ca
WorkingDirectory=

[Install]
WantedBy=multi-user.target
```
Here is the systemctl status
```
systemctl status step-ca.service
× step-ca.service - step-ca service
     Loaded: loaded (/etc/systemd/system/step-ca.service; enabled; preset: enabled)
    Drop-In: /nix/store/i5i4wmsi4l8378r1b50a1awqyjjxqa4d-system-units/step-ca.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Tue 2024-11-26 15:38:35 EST; 1 week 2 days ago
   Duration: 104ms
       Docs: https://smallstep.com/docs/step-ca
             https://smallstep.com/docs/step-ca/certificate-authority-server-production
    Process: 13037 ExecStart=/nix/store/5dk6c6ahfwqh5jfbxdskzlqcxajanbsy-step-ca-0.26.2/bin/step-ca /etc/smallstep/ca.json --password-file ${CREDENTIALS_DIRECTORY}/intermediate_password (code=exited, status=2)
   Main PID: 13037 (code=exited, status=2)
         IP: 0B in, 0B out
        CPU: 104ms

Nov 26 15:38:35 StepCA systemd[1]: step-ca.service: Scheduled restart job, restart counter is at 3.
Nov 26 15:38:35 StepCA systemd[1]: step-ca.service: Start request repeated too quickly.
Nov 26 15:38:35 StepCA systemd[1]: step-ca.service: Failed with result 'exit-code'.
Nov 26 15:38:35 StepCA systemd[1]: Failed to start step-ca service.
```

Here is my nix configuration file:
```
{ config, lib, pkgs, modulesPath,... }:
{
  imports =
    [ # Include the results of the hardware scan.
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
    ];

  networking.hostName = "ca";

  # pkgs
  environment.systemPackages = with pkgs; [
    fastfetch
    nload
    file
    lf
    wget
    git
    step-ca
    step-cli
    screen
   ];

  #Copy conf
  system.copySystemConfiguration = true;

  #Version
  system.stateVersion = "24.05"; # Did you read the comment?
  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = true;
  system.autoUpgrade.channel = "https://channels.nixos.org/nixos-24.05";

  #Allow UnFree
  nixpkgs.config.allowUnfree = true;

  #Alias
  environment.interactiveShellInit = ''
    alias dcu='docker-compose pull && docker-compose up -d'
    alias gup='cd /etc/nixos/ && git pull'
    alias update='nixos-rebuild switch'
    alias upgrade='nix-channel --update && nixos-rebuild switch --upgrade'
    alias conf='nano /etc/nixos/configuration.nix'
    alias gcd='nix-collect-garbage -d'
  '';

  #TimeZone
  time.timeZone = "America/New_York";

  #Garbage Collection
  nix.gc.automatic = true;
  nix.gc.dates = "03:15";

  #JournalCTL
  services.journald.extraConfig = "SystemMaxUse=100M";

  #Network
  networking.interfaces.eth0.ipv4.addresses = [ {
  address = "192.168.20.30";
  prefixLength = 24;
  } ];
  networking.defaultGateway.interface = "eth0";
  networking.defaultGateway.address = "192.168.20.1";
  networking.nameservers = [ "8.8.8.8" ];
  networking.extraHosts = "192.168.1.4 nas";
  networking.firewall.interfaces."eth0".allowedTCPPorts = [ 443 ];

  # CA Services
  services.step-ca.enable = true;
  services.step-ca.port = 8443;
  services.step-ca.intermediatePasswordFile = "/home/step/.step/passwd";
  services.step-ca.openFirewall = true;
  services.step-ca.address = "0.0.0.0";
  services.step-ca.settings = builtins.fromJSON (builtins.readFile /home/step/.step/config/ca.json);

  users.users.step = {
    home = "/home/step";
    group = "step";
    isNormalUser = true;
    extraGroups = [ "step-ca" "wheel" ];
  };

  users.groups.step = {};

  # Supress systemd units that don't work because of LXC
  systemd.suppressedSystemUnits = [
    "dev-mqueue.mount"
    "sys-kernel-debug.mount"
    "sys-fs-fuse-connections.mount"
  ];
}
```
This nixos is running on an LXC container in proxmox.
Thanks again
