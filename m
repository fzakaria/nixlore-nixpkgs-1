From: "sbrow" <sbrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Tue, 29 Sep 2026 19:15:21 +0000
Message-ID: <416320.c5896954545@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-5896954545
X-GitHub-Login: sbrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to get technitium working on my NixOS install (26.05): 

```nix
{ lib, ... }:
{
  # https://github.com/NixOS/nixpkgs/issues/416320
  systemd.services.technitium-dns-server.serviceConfig ={
    DynamicUser = lib.mkForce false;
    WorkingDirectory = lib.mkForce null;
    BindPaths = lib.mkForce null;
  };

  services.technitium-dns-server = {
    enable = true;
    openFirewall = true;

    firewallTCPPorts = [
      # Default
      53
      5380
      53443

      # extra
      # 443
      853
    ];

    firewallUDPPorts = [
      53
    ];
  };
}
```

```log
Sep 29 15:00:31 fw systemd[1]: Started Technitium DNS Server.
Sep 29 15:00:31 fw technitium-dns-server[1064962]: System.IO.IOException: Read-only file system : '/var/log/technitium'
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode)
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at System.IO.Directory.CreateDirectory(String path)
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerCore.LogManager.StartNewLogFile() in /build/technitium-dns-server-15.2.0/DnsServerCore/LogManager.cs:line 573
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerCore.LogManager.StartLogging() in /build/technitium-dns-server-15.2.0/DnsServerCore/LogManager.cs:line 407
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerCore.LogManager.ApplyLoggingType() in /build/technitium-dns-server-15.2.0/DnsServerCore/LogManager.cs:line 525
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerCore.LogManager.LoadConfigFile() in /build/technitium-dns-server-15.2.0/DnsServerCore/LogManager.cs:line 284
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerCore.LogManager..ctor(Boolean isPortableApp, String configFolder) in /build/technitium-dns-server-15.2.0/DnsServerCore/LogManager.cs:line 150
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerCore.DnsWebService..ctor(Boolean isPortableApp, String configFolder, Uri updateCheckUri) in /build/technitium-dns-server-15.2.0/DnsServerCore/DnsWebService.cs:line 167
Sep 29 15:00:31 fw technitium-dns-server[1064962]:    at DnsServerApp.Program.Main(String[] args) in /build/technitium-dns-server-15.2.0/DnsServerApp/Program.cs:line 81
Sep 29 15:00:31 fw technitium-dns-server[1064962]:
Sep 29 15:00:31 fw technitium-dns-server[1064962]: Technitium DNS Server is stopping...
Sep 29 15:00:31 fw technitium-dns-server[1064962]: Technitium DNS Server was stopped successfully.
```
