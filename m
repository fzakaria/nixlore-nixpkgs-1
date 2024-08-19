From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Mon, 19 Aug 2024 00:48:00 +0000
Message-ID: <335593.rc1721105115@nixpkgs.nixlore.dev>
In-Reply-To: <335593.rc1721090831@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev> <335593.rc1721090831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#discussion_r1721105115
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1121,7 +1121,13 @@ substituteAllInPlace() {
> [...]
> -        install -m 0600 <(export 2>/dev/null) "$NIX_BUILD_TOP/env-vars" || true
> +        # On darwin, install(1) cannot be called with /dev/stdin or fd from process substitution
> +        # so first we create the file and then write to it
> +        # See https://github.com/NixOS/nixpkgs/issues/335016
> +        {
> +            install -m 0600 /dev/null "$NIX_BUILD_TOP/env-vars" && \
> +            export 2>/dev/null >| "$NIX_BUILD_TOP/env-vars"
> +        } || true

My point is that we are getting sidetracked. Can we just get this merged and discuss the implications of failing the command or not in a different issue?

The `|| true` was already there so nothing is changed in that regard. Removing it _is a breaking change_ so it should have its own PR, if any.
