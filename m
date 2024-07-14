From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Sun, 14 Jul 2024 08:05:16 +0000
Message-ID: <319836.rc1677072478@nixpkgs.nixlore.dev>
In-Reply-To: <319836.rc1665430150@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev> <319836.rc1665430150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#discussion_r1677072478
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

@Mic92 Thanks!

I've opened https://github.com/NixOS/nixpkgs/pull/327053 to update master to 0.21.1.

Okay for the update to stable, I don't have a preference either way; will backport that new PR to stable directly then
