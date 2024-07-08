From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Mon, 08 Jul 2024 20:45:44 +0000
Message-ID: <325391.c2215252201@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2215252201
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I could repro after patching the package to get around the /run/secrets issue. I only set .enable and .package.

```nix
  services.mealie = {
    enable = true;
    package = pkgs.mealie.overrideAttrs (o: {
      patches = (o.patches or [ ]) ++ [
        (pkgs.fetchpatch {
          url = "https://github.com/mealie-recipes/mealie/commit/445754c5d844ccf098f3678bc4f3cc9642bdaad6.patch";
          hash = "sha256-ZdATmSYxhGSjoyrni+b5b8a30xQPlUeyp3VAc8OBmDY=";
          revert = true;
        })
      ];
    });
  };
```
