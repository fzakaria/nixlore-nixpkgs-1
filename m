From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 20:32:10 +0000
Message-ID: <294516.rc1526803749@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526643526@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526643526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526803749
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

What's funny about `SOURCE_DATE_EPOCH` is that `ant` partially respects it in the [`tstamp` task](https://github.com/search?q=repo%3Aapache%2Fant%20SOURCE_DATE_EPOCH&type=code), but doesn't support it in the archive tasks. I might open an issue on upstream, and then maybe they can handle this whole ordeal, which is much less error-prone. (Though it will probably take a while before it's done)
