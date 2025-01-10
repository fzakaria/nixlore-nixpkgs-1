From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-build-vm: Remove Nixpkgs path dependency
Date: Fri, 10 Jan 2025 17:42:18 +0000
Message-ID: <372492.rc1910710551@nixpkgs.nixlore.dev>
In-Reply-To: <372492.rc1909923188@nixpkgs.nixlore.dev>
References: <372492@nixpkgs.nixlore.dev> <372492.rc1909923188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372492#discussion_r1910710551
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

> Especially when it did not look like any other replacement in your PR used paths.

Yes, but I have a few 100 more replacements coming up eventually - the goal is to replace substituteAll entirely. So there might be more paths coming up.
