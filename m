From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:16:35 +0000
Message-ID: <402019.rc2197709890@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197709890
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -359,6 +359,12 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  inherit (callPackage ../by-name/de/depthai-core/package.nix { })
> +    depthai-core
> +    depthai-core-minimal
> +    depthai-core-full
> +    ;

Okay, a few things:

1. default.nix is seemingly unused then and should be removed; 
2. `package.nix`es in by-name should resolve to a derivation, not an attrset. The fact that it's not and then you're masking it in `all-packages.nix` is very cursed and will likely break something at some point.
3. To fix 2, just use `depthai-core-full = depthai-core.override { ... }` in `all-packages.nix`
