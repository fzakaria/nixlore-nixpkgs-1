From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 20:06:17 +0000
Message-ID: <294516.rc1526782560@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526625936@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526625936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526782560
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

I agree that using `.` is fine, because when `postPatch` runs, the builder will almost always be in `sourceRoot`, the lowest "editable" directory.

And if this misses one very niche case, we can always just update the script or call `patchAntBuildfiles` manually.
