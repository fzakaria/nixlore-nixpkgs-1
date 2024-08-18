From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Sun, 18 Aug 2024 23:50:33 +0000
Message-ID: <335593.rc1721090831@nixpkgs.nixlore.dev>
In-Reply-To: <335593.patch.d00775c1d9a3@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev> <335593.patch.d00775c1d9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#discussion_r1721090831
X-GitHub-Login: n8henrie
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

I'm still unclear on why we want to `|| true` this; the whole point of this issue and PR is that "this is a problem." It certainly would be nice to pick up on problems here sooner (i.e. in CI prior to merge into master / unstable) due to a failure rather than later. If we didn't `|| true`, we might not be dealing with this issue in the first place. Just my 2¢.
