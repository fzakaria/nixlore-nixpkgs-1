From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] electron{,-bin}: add passthru.dist attribute and use treewide
Date: Wed, 03 Jul 2024 17:07:08 +0000
Message-ID: <313442.rc1664506579@nixpkgs.nixlore.dev>
In-Reply-To: <313442.patch.cade99381b70@nixpkgs.nixlore.dev>
References: <313442@nixpkgs.nixlore.dev> <313442.patch.cade99381b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313442#discussion_r1664506579
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -108,7 +108,7 @@ buildNpmPackage' rec {
>      '' else ''
>      npm exec electron-builder -- \
>        --dir \
> -      -c.electronDist=${electron}/libexec/electron \
> +      -c.electronDist=${electron.dist} \

could modify line 95 similarly to in some other packages touched in this PR.
