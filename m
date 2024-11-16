From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect-failure.sh: fix variabl existence check
Date: Sat, 16 Nov 2024 15:23:27 +0000
Message-ID: <355953.rc1844997223@nixpkgs.nixlore.dev>
In-Reply-To: <355953.rc1844997031@nixpkgs.nixlore.dev>
References: <355953@nixpkgs.nixlore.dev> <355953.rc1844997031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355953#discussion_r1844997223
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -37,7 +37,7 @@ echo "testBuildFailure: Original builder produced exit code: $r"
>  #
>  # # from stdenv setup.sh
>  getAllOutputNames() {
> -    if [ -n "$__structuredAttrs" ]; then
> +    if [ -v "__structuredAttrs" ]; then
>          echo "${!outputs[*]}"
>      else
>          echo "$outputs"

Or put differently: Will this ever work? I.e. will `$__structuredAttrs` be set here at all, even in the case when it's enabled?
