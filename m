From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 20:09:44 +0000
Message-ID: <294516.rc1526785141@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526643526@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526643526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526785141
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh b/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh
> @@ -0,0 +1,30 @@
> [...]
> +# This is done to make the final archives deterministic
> +patchAntBuildfile() {
> +    local buildfile="$1"
> +    # using `local-name()` ignores the `xmlns` attribute in a parent node
> +    @xmlstarlet@ ed --inplace \
> +        --var T '//*[local-name()="jar" or local-name()="war"]' \
> +        --update '$T/@modificationtime' -v 0 \
> +        --insert '$T[not(@modificationtime)]' -t attr -n 'modificationtime' -v 0 \

A bit unrelated to the suggestion, but what would you say, should the script only set `modificationtime` if it's unset or should it also override it if the attribute already exists? The current impl overrides, but maybe that's not needed.
