From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 19:22:15 +0000
Message-ID: <294516.rc1526733144@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526636453@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526636453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526733144
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh b/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh
> @@ -0,0 +1,30 @@
> [...]
> +
> +patchAntBuildfilesHook() {
> +    find "$NIX_BUILD_TOP" -name '*.xml' -type f -writable -print0 |
> +        while IFS= read -r -d '' file; do
> +            # check if the xml file has any <target> nodes inside a top-level <project> node
> +            # this is done to only patch ant buildfiles, not just any xml file
> +            # using `local-name()` ignores the `xmlns` attribute in the <project> node
> +            if @xmlstarlet@ sel -Q -t -c '/*[local-name()="project"]/*[local-name()="target"]' "$file"; then

Again, use `lib.escapeShellArg` when setting replacements and it will be both more correct and you won't need to think about quoting at every use-site.
