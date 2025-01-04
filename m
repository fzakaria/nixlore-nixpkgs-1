From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Sat, 04 Jan 2025 22:20:41 +0000
Message-ID: <370719.rc1903160825@nixpkgs.nixlore.dev>
In-Reply-To: <370719.patch.8801d2fd46ad@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev> <370719.patch.8801d2fd46ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719#discussion_r1903160825
X-GitHub-Login: jshcmpbll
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

To follow the existing pattern we should just add lib here
