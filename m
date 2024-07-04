From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Thu, 04 Jul 2024 13:13:12 +0000
Message-ID: <319836.rc1665696960@nixpkgs.nixlore.dev>
In-Reply-To: <319836.rc1665430150@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev> <319836.rc1665430150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#discussion_r1665696960
X-GitHub-Login: martinetd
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

(I'm switching to fetchpatch for the couple of patches that stay in https://github.com/NixOS/nixpkgs/commit/875e88e8c28ff4cb4ab9065fe01291249ce35700 for the bpftrace 0.21.1 upgrade -- but thought it'd make sense to only fix things so we can backport that to stable branch and only update for master; if it's less work we can just update everything... But the current situation is broken so it'd be great to merge something, whichever it is)
