From: "mirror230469" <mirror230469@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_prosody_0.12.4_=E2=86=92_0.13.2?=
Date: Sun, 15 Jun 2025 19:02:22 +0000
Message-ID: <390694.c2974602459@nixpkgs.nixlore.dev>
In-Reply-To: <390694@nixpkgs.nixlore.dev>
References: <390694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390694#issuecomment-2974602459
X-GitHub-Login: mirror230469
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing maybe caused by the systemd unit not accepting `prosodyctl start` in `ExecStart` according to the error message.
By comparing it with the [unit shipped by arch linux](https://gitlab.archlinux.org/archlinux/packaging/packages/prosody/-/commit/e2d3acb46386ad2641a68c04af4f33b103862c60), that maybe fixed by something like this: 
```nix
  # https://gitlab.archlinux.org/archlinux/packaging/packages/prosody/-/commit/e2d3acb46386ad2641a68c04af4f33b103862c60
  systemd.services.prosody.serviceConfig = {
    Type = lib.mkForce "simple";
    ExecStart = lib.mkForce "${cfg.package}/bin/prosody -F";
    Restart = "on-abnormal";
    AmbientCapabilities = "CAP_NET_BIND_SERVICE";
  };
```

I actually directly modify the nixos-module.


And this is how I use version 13.0.2 (work for me):
```nix
  services.prosody.package = pkgs.prosody.overrideAttrs (
    finalAttrs: previousAttrs: {
      version = "13.0.2";
      src = pkgs.fetchurl {
        url = "https://prosody.im/downloads/source/${previousAttrs.pname}-${finalAttrs.version}.tar.gz";
        sha256 = "sha256-PmG9OW83ylJF3r/WvkmkemGRMy8Pqi1O5fAPuwQK3bA=";
      };
      communityModules = pkgs.fetchhg {
        # prosody-13.0.2.tar.gz	719.5 KiB	2025-May-29 20:35
        # Find a rev match the prosody-13.0.2.tar.gz release datetime
        url = "https://hg.prosody.im/prosody-modules";
        rev = "a4d7fefa4a8b";
        sha256 = "sha256-lPxKZlIVyAt1Nx+PQ0ru0qihJ1ecBbvO0fMk+5D+NzE=";
      };
    }
  );
```

I am not sure about all the systemd config thing (e.g. I have no idea of what `AmbientCapabilities` is, and a bunch of config in the arch linux systemd unit config ) so I am not sumitting a PR, sorry.

EDIT: I was told that `AmbientCapabilities = "CAP_NET_BIND_SERVICE";` is required to let non root user allow binding low ports below 1024 in some cases
