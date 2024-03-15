From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 20:20:04 +0000
Message-ID: <294516.rc1526793200@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526634403@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526634403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526793200
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh b/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh
> @@ -0,0 +1,30 @@
> [...]
> +        --var T '//*[local-name()="jar" or local-name()="war"]' \
> +        --update '$T/@modificationtime' -v 0 \
> +        --insert '$T[not(@modificationtime)]' -t attr -n 'modificationtime' -v 0 \
> +        "$buildfile"
> +}
> +
> +patchAntBuildfilesHook() {
> +    find "$NIX_BUILD_TOP" -name '*.xml' -type f -writable -print0 |

If someone has a problem, they can always set `dontPatchAntBuildfiles` and call `patchAntBuildfile` manually. Implementing a pattern based blacklist/whitelist system is a bit too tedious IMO.
