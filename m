From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpadneo: 0.9.6 -> 0.9.6-unstable-2024-03-10
Date: Mon, 15 Apr 2024 16:52:00 +0000
Message-ID: <296702.c2057374156@nixpkgs.nixlore.dev>
In-Reply-To: <296702@nixpkgs.nixlore.dev>
References: <296702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296702#issuecomment-2057374156
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually seemingly works!

```nix
    nixpkgs.overlays = [
      (final: prev: {
        linux_xanmod_latest_snowflake_packages = final.linux_xanmod_latest_snowflake.extend (self: super: {
          xpadneo = super.xpadneo.overrideAttrs (o: rec {
            src = final.fetchFromGitHub {
              owner = "atar-axis";
              repo = "xpadneo";
              rev = "be25f7ba836fba99def5d7bc85fcf26696a2fbf9";
              hash = "sha256-l8O6rNbA7xn/zZWaccyr2M4ZkcSHxPH1ohptW+UFgxo=";
            };
          });
        });
        linux_xanmod_latest_snowflake = prev.pkgs.linuxPackagesFor
          (prev.pkgs.linux_xanmod_latest.override (old:
            with prev.lib; {
              ignoreConfigErrors = true;
              suffix = "xanmod1";
              version = "6.6.25";
              modDirVersion = "6.6.25-xanmod1";
              src = pkgs.fetchFromGitHub {
                owner = "xanmod";
                repo = "linux";
                rev = "df32b000046c82c315edc9420daa399341b2efb3";
                hash = "sha256-f375jX0BTlccJoeEFDQ2ZaVWQhcnWqcSNYHzGjS2DQo=";
              };
            }));
      })
    ];
```
