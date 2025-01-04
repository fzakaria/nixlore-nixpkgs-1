From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Sat, 04 Jan 2025 23:05:22 +0000
Message-ID: <370719.rc1903165202@nixpkgs.nixlore.dev>
In-Reply-To: <370719.rc1903160825@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev> <370719.rc1903160825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719#discussion_r1903165202
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
> @@ -149,8 +152,11 @@ let
>            mkdir -p $out
>            test -e ${lib.escapeShellArg appimageName}
>            appimage-run ${lib.escapeShellArg appimageName} -i -y -n -C $out
> +          mkdir -p $out/lib
> +          tar xvf $out/share/panels/dvpanel-framework-linux-x86_64.tgz -C $out/lib
>  
>            mkdir -p $out/{configs,DolbyVision,easyDCP,Fairlight,GPUCache,logs,Media,"Resolve Disk Database",.crashreport,.license,.LUT}

Fixed, my apologies for the messy commit history. I ran nixfmt as suggested by the pipeline and had to revert as it messes up the diff.
