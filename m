From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: warn about cross-compile only with non-default
Date: Tue, 11 Mar 2025 18:21:59 +0000
Message-ID: <379593.rc1989897129@nixpkgs.nixlore.dev>
In-Reply-To: <379593.patch.47131bd1f1c4@nixpkgs.nixlore.dev>
References: <379593@nixpkgs.nixlore.dev> <379593.patch.47131bd1f1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379593#discussion_r1989897129
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -1,15 +1,35 @@
>  needsTarget=true
> +targetValue=""
> +
> +declare -i n=0
> +nParams=${#params[@]}
> +while (("$n" < "$nParams")); do

fwiw it might be nicer to write this as a function that uses `shift` for this, but w/e, I am more in favour of getting this shipped than bikeshedding the way it is written.
