From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Tue, 02 Jan 2024 01:20:08 +0000
Message-ID: <278050.c1873551610@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1873551610
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell Thanks for getting on this! I just tried importing my v4 backup from an OCI container I was running and it seems to have mostly worked except it failed to restart. Restarting the service manually seems to fix it.

```
Jan 01 17:12:21 fiyarr NzbDrone[74440]: [Info] LifecycleService: Restart requested.
Jan 01 17:12:21 fiyarr NzbDrone[74543]: The command could not be loaded, possibly because:
Jan 01 17:12:21 fiyarr NzbDrone[74543]:   * You intended to execute a .NET application:
Jan 01 17:12:21 fiyarr NzbDrone[74543]:       The application '/data=/var/lib/sonarr/.config/NzbDrone' does not exist.
Jan 01 17:12:21 fiyarr NzbDrone[74543]:   * You intended to execute a .NET SDK command:
Jan 01 17:12:21 fiyarr NzbDrone[74543]:       No .NET SDKs were found.
Jan 01 17:12:21 fiyarr NzbDrone[74543]: Download a .NET SDK:
Jan 01 17:12:21 fiyarr NzbDrone[74543]: https://aka.ms/dotnet-download
Jan 01 17:12:21 fiyarr NzbDrone[74543]: Learn about SDK resolution:
Jan 01 17:12:21 fiyarr NzbDrone[74543]: https://aka.ms/dotnet/sdk-not-found
Jan 01 17:12:21 fiyarr systemd[1]: sonarr.service: Deactivated successfully.
Jan 01 17:12:21 fiyarr systemd[1]: sonarr.service: Consumed 5.630s CPU time, received 3.3M IP traffic, sent 69.5K IP traffic.
```

Migrating from v3 to v4 also seems to work. I reverted to v3, restored my v3 backup, and then upgraded and all my series were still there.

This is how I am testing v4

```nix
  services.sonarr =
    let
      sonarr4 = import
        (builtins.fetchTarball {
          url = "https://github.com/purcell/nixpkgs/archive/16d725c6f48995ed905d0f70adf7f9a9a4445415.tar.gz";
          sha256 = "02daj2xgq9k9mp7s3xdh7p6m0i4l8i3id7i7kxzgpfh9r8h6h3jl";
        })
        {
          inherit (config.nixpkgs) config;
          system = "x86_64-linux";
        };
      package = sonarr4.sonarr;
    in
    {
      enable = true;
      openFirewall = true;
      user = "media";
      group = "media";
      inherit package;
    };
```
