From: "BeiNacht" <BeiNacht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xone kernel driver
Date: Wed, 18 Sep 2024 11:38:50 +0000
Message-ID: <342775.c2358235996@nixpkgs.nixlore.dev>
In-Reply-To: <342775@nixpkgs.nixlore.dev>
References: <342775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342775#issuecomment-2358235996
X-GitHub-Login: BeiNacht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the Code in the linked PR 6.11 and xone are running fine. Here the overlay if someone needs it
`  (self: super: {
        linuxPackages_latest = super.linuxPackages_latest.extend (lpself: lpsuper: {
          xone = super.linuxPackages_latest.xone.overrideAttrs (oldAttrs: rec {
            version = "0-unstable-latest";
            src = pkgs.fetchFromGitHub {
              owner = "tskaar";
              repo = "xone";
              rev = "28df566c38e0ee500fd5f74643fc35f21a4ff696";
              hash = "sha256-++ScZiHnf8v7TjNBTQm7qGm3FALGp440avuQUuA86O4=";
            };
          });
        });
      })`
