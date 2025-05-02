From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: unbreak on clang
Date: Fri, 02 May 2025 14:24:07 +0000
Message-ID: <403630.rc2071692690@nixpkgs.nixlore.dev>
In-Reply-To: <403630.rc2071663092@nixpkgs.nixlore.dev>
References: <403630@nixpkgs.nixlore.dev> <403630.rc2071663092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403630#discussion_r2071692690
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olm/package.nix b/pkgs/by-name/ol/olm/package.nix
> @@ -21,11 +21,18 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      substituteInPlace olm.pc.in \
> +        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> +    ''
> +    # Clang 19 has become more strict about assigning to const variables
> +    # Patch from https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=281497
> +    + lib.optionalString stdenv.cc.isClang ''

Hahah as you might've seen, I also made a PR. I did check if someone else did but I saw nothing, I struggled for a bit to find the culprit (I don't own a darwin machine), went on godbolt, finally submitted a fix, found myselves beaten by half an hour 😆
