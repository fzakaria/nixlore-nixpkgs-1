From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 20:16:28 +0000
Message-ID: <294516.rc1526790437@nixpkgs.nixlore.dev>
In-Reply-To: <294516.rc1526636453@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.rc1526636453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526790437
X-GitHub-Login: TomaSajt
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

We could also just use `propagatedBuildInputs`, though that would spill the implementation (the fact that this uses `xmlstarlet`) out into the build environment.
I went ahead and used `lib.escapeShellArg`
