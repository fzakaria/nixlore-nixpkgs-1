From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vanta: init
Date: Mon, 02 Sep 2024 07:32:14 +0000
Message-ID: <338387.c2324016898@nixpkgs.nixlore.dev>
In-Reply-To: <338387@nixpkgs.nixlore.dev>
References: <338387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338387#issuecomment-2324016898
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to this point:
```
$ systemd-analyze security vanta.service --no-pager | tail -n 1
→ Overall exposure level for vanta.service: 2.6 OK 🙂
```
while still running and seemingly able to do its job of monitoring the filesystem

this is the hardened config:

```nix
# vanta-cli expects to find and use 'cert.pem' and 'osquery.em' in /var/vanta
# this creates the service's StateDirectory in advance, and places the cert symlink there
systemd.tmpfiles.rules = [
  "d /var/lib/vanta"
  "L /var/lib/vanta/cert.pem - - - - ${cfg.package}/var/vanta/cert.pem"
  "L /var/vanta/ - - - - /var/lib/vanta"
];

systemd.services.vanta = {
  wantedBy = [ "multi-user.target" ];
  serviceConfig = {
    PrivateTmp = true;
    NoNewPrivileges = true;
    RestrictNamespaces = true;
    RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
    CapabilityBoundingSet = "CAP_DAC_OVERRIDE CAP_SYS_ADMIN CAP_WRITE CAP_CREATE CAP_FOWNER CAP_CHOWN";
    ProtectSystem = "strict";
    PrivateDevices = true;
    ProtectKernelModules = true;
    ProtectKernelLogs = true;
    ProtectClock = true;
    ProtectControlGroups = true;
    ProtectHostname = true;
    ProtectKernelTunables = true;
    ProtectProc = "invisible";
    ProtectHome = "read-only";
    SystemCallArchitectures = "native";
    SystemCallFilter = "@system-service";
    SystemCallErrorNumber = "EPERM";
    MemoryDenyWriteExecute = true;
    ProcSubset = "pid";
    LockPersonality = true;
    RestrictRealtime = true;
    RestrictSUIDSGID = true;
    # vanta expects to find its many files in /var/vanta, but it also expects to be able to
    # write other files (and a log directory) in the same directory
    StateDirectory = "vanta";
    BindReadOnlyPaths =
      let
        # skip cert.pem because it shows up as an empty file if included here
        vantaFiles = [
          "launcher"
          "metalauncher"
          "osqueryd"
          "osquery-vanta.ext"
          "vanta-cli"
        ];
        fileToBind = file: "${cfg.package}/var/vanta/${file}:/var/vanta/${file}:norbind";
      in
      lib.map fileToBind vantaFiles;
  };
};
```
