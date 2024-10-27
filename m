From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 11:24:56 +0000
Message-ID: <351627.rc1818066700@nixpkgs.nixlore.dev>
In-Reply-To: <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev> <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627#discussion_r1818066700
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -51,29 +51,8 @@ buildPythonPackage rec {
> [...]
> -        newStr = lib.concatMapStringsSep ", " quote new;
> -      in
> -      ''
> -        substituteInPlace $out/${python.sitePackages}/triton/common/build.py \
> -          --replace '${oldStr}' '${newStr}'
> -      ''
> -    );
> +      chmod +x "$out/${python.sitePackages}/triton/backends/nvidia/bin/ptxas"

There was a refactor which seems to have changed the pathing for the various backends.
