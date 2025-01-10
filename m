From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-build-vm: Remove Nixpkgs path dependency
Date: Fri, 10 Jan 2025 17:54:06 +0000
Message-ID: <372492.rc1910726698@nixpkgs.nixlore.dev>
In-Reply-To: <372492.rc1909923188@nixpkgs.nixlore.dev>
References: <372492@nixpkgs.nixlore.dev> <372492.rc1909923188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372492#discussion_r1910726698
X-GitHub-Login: philiptaron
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

I originally did `toString` on the inputs to `replaceVars` that and was counseled against in in the original `replaceVars` PR. I'm fine with this quick workaround; let's see if there are other instances like this.
