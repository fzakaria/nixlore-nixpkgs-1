From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 17:37:25 +0000
Message-ID: <294516.rc1526624939@nixpkgs.nixlore.dev>
In-Reply-To: <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526624939
X-GitHub-Login: bjornfor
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

For correctness, `@xmlstarlet@` should be quoted (`"@xmlstarlet@"`).
