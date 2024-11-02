From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-snapshots
Date: Sat, 02 Nov 2024 16:23:17 +0000
Message-ID: <330528.c2453038644@nixpkgs.nixlore.dev>
In-Reply-To: <330528@nixpkgs.nixlore.dev>
References: <330528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330528#issuecomment-2453038644
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until an official nixpkg for vivaldi-snapshots is rolled out, you can override the current stable vivaldi nixpkg with the following:

```
home.packages =
  let
        vivaldi =
          (pkgs.vivaldi.override {
            isSnapshot = true;
          }).overrideAttrs
            (_: {
              src =
                let
                  version = "7.0.3495.5";
                in
                pkgs.fetchurl {
                  url = "https://downloads.vivaldi.com/snapshot/vivaldi-snapshot_${version}-1_amd64.deb";
                  hash = "sha256-Y+weoZWFlnoGXa31bDmVMcXvU5fd6gX7zd7r2VKPZLk=";
                };
            });
  in
  [ vivaldi ]
```

Note: If you are new to overrides, be sure to update the version number line and the base64 hash line with the latest version's info.

Full credit for this override goes to https://github.com/letThemPlay
