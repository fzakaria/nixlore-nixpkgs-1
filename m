From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 17:40:00 +0000
Message-ID: <294516.rc1526627603@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526624939@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526624939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526627603
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh b/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh
> @@ -0,0 +1,30 @@
> +
> +
> +# Sets the `modificationtime` attribute on the <jar> and <war> ant tasks
> +# This is done to make the final archives deterministic
> +patchAntBuildfile() {
> +    local buildfile="$1"
> +    # using `local-name()` ignores the `xmlns` attribute in a parent node
> +    @xmlstarlet@ ed --inplace \

Even better would be to use `lib.escapeShellArg` when setting this replacement.
