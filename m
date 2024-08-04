From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.11.1 -> 1.12.0
Date: Sun, 04 Aug 2024 03:34:23 +0000
Message-ID: <330788.c2267277997@nixpkgs.nixlore.dev>
In-Reply-To: <330788@nixpkgs.nixlore.dev>
References: <330788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330788#issuecomment-2267277997
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an override if you need

```nix
pkgs.rbw.override (super: {
          rustPlatform =
            super.rustPlatform
            // {
              buildRustPackage = args:
                super.rustPlatform.buildRustPackage (args
                  // {
                    version = "1.12.1";
                    src = pkgs.fetchFromGitHub {
                      owner = "doy";
                      repo = "rbw";
                      rev = "1.12.1";
                      hash = "sha256-+1kalFyhk2UL+iVzuFLDsSSTudrd4QpXw+3O4J+KsLc=";
                    };
                    cargoHash = "sha256-cKbbsDb449WANGT+x8APhzs+hf5SR3RBsCBWDNceRMA=";
                  });
            };
        });
```
