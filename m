From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-static: init
Date: Sat, 14 Sep 2024 10:18:22 +0000
Message-ID: <341780.rc1759711473@nixpkgs.nixlore.dev>
In-Reply-To: <341780.rc1759709794@nixpkgs.nixlore.dev>
References: <341780@nixpkgs.nixlore.dev> <341780.rc1759709794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341780#discussion_r1759711473
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26041,12 +26041,8 @@ with pkgs;
> [...]
> -  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {
> -    # musl roadmap has RISC-V support projected for 1.1.20
> -    busybox = if !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isLoongArch64 && stdenv.hostPlatform.libc != "bionic"
> -              then pkgsStatic.busybox
> -              else busybox;
> -  };
> +  busybox-static = busybox.override { enableStatic = true; };
> +  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix { };

Also, @szlend, this kind of contradicts the comment you added in https://github.com/NixOS/nixpkgs/pull/314845/files#diff-baf2a52d7f904b2863c773307b5c8fd5969e0da50b97b696ead87818f001c710R9-R11. Essentially this PR just takes it a step further and follows through on that comment.
