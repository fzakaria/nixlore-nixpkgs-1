From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect-failure.sh: fix variabl existence check
Date: Mon, 06 Jan 2025 04:00:28 +0000
Message-ID: <355953.rc1903626028@nixpkgs.nixlore.dev>
In-Reply-To: <355953.rc1844997031@nixpkgs.nixlore.dev>
References: <355953@nixpkgs.nixlore.dev> <355953.rc1844997031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355953#discussion_r1903626028
X-GitHub-Login: MattSturgeon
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

Opened #371337
