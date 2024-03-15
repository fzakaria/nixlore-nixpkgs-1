From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 17:46:39 +0000
Message-ID: <294516.rc1526634403@nixpkgs.nixlore.dev>
In-Reply-To: <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526634403
X-GitHub-Login: bjornfor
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

Since ant defaults to read `build.xml`, perhaps the hook should only look for those files by default? I realize that you verify the file contents, so there's little risk of editing the wrong files, but it seems a bit "brute force" to me to process all XML files. One alternative is to make the file pattern configurable/overridable per derivation.

(Just thinking out loud, this is not me blocking merge.)
