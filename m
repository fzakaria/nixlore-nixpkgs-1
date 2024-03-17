From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:25:49 +0000
Message-ID: <296581.rc1527466326@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527464677@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527464677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527466326
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/always-patchelf.sh b/pkgs/stdenv/freebsd/always-patchelf.sh
> @@ -0,0 +1,5 @@
> +fixupOutputHooks+=(_FreeBSDPatchelfShrink)
> +
> +_FreeBSDPatchelfShrink() {
> +    find $prefix -type f | xargs -n1 patchelf --shrink-rpath &>/dev/null || true

not necessarily - shared objects are often -x and need to be patchelfed.
