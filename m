From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Fri, 05 Jul 2024 16:16:56 +0000
Message-ID: <319836.rc1666973543@nixpkgs.nixlore.dev>
In-Reply-To: <319836.rc1665430150@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev> <319836.rc1665430150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#discussion_r1666973543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
> @@ -41,9 +41,21 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://github.com/bpftrace/bpftrace/pull/3152 (merged)
> +    ./tcp-bt-no-includes.patch
> +    # https://github.com/bpftrace/bpftrace/pull/3262 (merged)
> +    ./runqlat-bt-no-includes.patch
> +    # https://github.com/bpftrace/bpftrace/pull/3242 (merged)
> +    ./kheaders-not-found-message-fix.patch
> +    # https://github.com/bpftrace/bpftrace/pull/3265
> +    ./kheaders-not-found-message-only-on-error.patch

Good to know, then we can obviously not fetch them. Just re-request a review from me when you are done.
