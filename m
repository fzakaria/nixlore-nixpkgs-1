From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-build-vm: Remove Nixpkgs path dependency
Date: Fri, 10 Jan 2025 18:00:07 +0000
Message-ID: <372492.rc1910750930@nixpkgs.nixlore.dev>
In-Reply-To: <372492.rc1909923188@nixpkgs.nixlore.dev>
References: <372492@nixpkgs.nixlore.dev> <372492.rc1909923188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372492#discussion_r1910750930
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-build-vms/package.nix b/pkgs/by-name/ni/nixos-build-vms/package.nix
> @@ -10,7 +10,7 @@ replaceVarsWith {
>  
>    replacements = {
>      inherit runtimeShell;
> -    buildVms = ./build-vms.nix;
> +    buildVms = "${./build-vms.nix}";
>    };

A quick grep only came up with one other potential candidate:

https://github.com/NixOS/nixpkgs/blob/3f14b8543b706eefcc086b69c744f3e0445806dc/pkgs/development/tools/build-managers/gradle/default.nix#L214-L218
