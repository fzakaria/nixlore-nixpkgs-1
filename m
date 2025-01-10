From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-build-vm: Remove Nixpkgs path dependency
Date: Fri, 10 Jan 2025 07:36:56 +0000
Message-ID: <372492.rc1909942849@nixpkgs.nixlore.dev>
In-Reply-To: <372492.rc1909923188@nixpkgs.nixlore.dev>
References: <372492@nixpkgs.nixlore.dev> <372492.rc1909923188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372492#discussion_r1909942849
X-GitHub-Login: jtojnar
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

I am split on that, hence just the quick workaround. Especially when it did not look like any other replacement in your PR used paths.

It might be useful to have real file system paths sometimes. Though, I guess one can always use `toString` in the caller, and `derivation` does copy paths passed to it to the store, so it might be better to do the same for consistency.
