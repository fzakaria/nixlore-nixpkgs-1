From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: fix build on Darwin
Date: Fri, 11 Oct 2024 01:10:19 +0000
Message-ID: <346967.rc1796287955@nixpkgs.nixlore.dev>
In-Reply-To: <346967.patch.718741995339@nixpkgs.nixlore.dev>
References: <346967@nixpkgs.nixlore.dev> <346967.patch.718741995339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346967#discussion_r1796287955
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -34,13 +37,33 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    # Resolves `error: expected expression` on clang
> +    # See: https://github.com/rpm-software-management/rpm/issues/2435.
> +    (fetchpatch2 {
> +      url = "https://github.com/rpm-software-management/rpm/commit/3b7cc5b5362fc22cb6f96180741e2701e703844d.diff?full_index=1";
> +      hash = "sha256-pBKYQK97RkK9bigroNVgeDrR37poFSUBdEpB/RjwK5A=";
> +    })

This is included in 4.19 and 4.20; we should probably bump the version instead. If not, we should at least point to `b960c0b43a080287a7c13533eeb2d9f288db1414`, which is the version of the commit that was landed and won’t get GC’d.
