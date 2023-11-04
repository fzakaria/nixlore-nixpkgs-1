From: "gfsd3v" <gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sat, 04 Nov 2023 17:27:13 +0000
Message-ID: <261103.c1793501909@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793501909
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry to bother, I would love to try this but I just got started with NixOS yesterday, what would be the best way to add this branch as a package on my Nix config?

If I understood things correctly it would be something like this without the `overrideAttrs` bc the patch is already included?

```nix
environment.systemPackages =
    let
      lunarvim = (pkgs.callPackage (import (builtins.fetchurl {
        url = "https://raw.githubusercontent.com/NixOS/nixpkgs/266e0f99a483d8e699f32b050c55981fd950de70/pkgs/by-name/lu/lunarvim/package.nix";
        sha256 = "fa44f06a517c686d181f35ee255d4e0c00c6f52473cf1a3b9586c4e511efb7d7";
      })) {}).overrideAttrs(prev: {
        patches = [(
	  pkgs.fetchurl {
            url = "https://github.com/LunarVim/LunarVim/commit/d187cbd03fbc8bd1b59250869e0e325518bf8798.patch";
            sha256 = "00677d3d5a4882d7ee5709e0494a5d8f7c58cea8bdcf467ce59222f9cc493366";
	  }
	)];
      });
    in
      with pkgs; [
        lunarvim
      ]
```

thanks in advance for the help 🙏
