From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 17:22:47 +0000
Message-ID: <346947.rc1795835661@nixpkgs.nixlore.dev>
In-Reply-To: <346947.rc1795823378@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.rc1795823378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1795835661
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -529,11 +525,11 @@ in stdenv.mkDerivation {
> [...]
> -      -DLibEdit_INCLUDE_DIRS=${libedit.dev}/include
> -      -DLibEdit_LIBRARIES=${libedit}/lib/libedit${stdenv.hostPlatform.extensions.sharedLibrary}
> -      -DCURSES_INCLUDE_DIRS=${if stdenv.hostPlatform.isDarwin then "/var/empty" else ncurses.dev}/include
> -      -DCURSES_LIBRARIES=${ncurses}/lib/libncurses${stdenv.hostPlatform.extensions.sharedLibrary}
> -      -DPANEL_LIBRARIES=${ncurses}/lib/libpanel${stdenv.hostPlatform.extensions.sharedLibrary}
> +      -DLibEdit_INCLUDE_DIRS=${lib.getInclude libedit}/include
> +      -DLibEdit_LIBRARIES=${lib.getLib libedit}/lib/libedit${stdenv.hostPlatform.extensions.sharedLibrary}
> +      -DCURSES_INCLUDE_DIRS=${lib.getInclude ncurses}/include

The old SDK included a vendored ncurses, which is built in ncurses 5 compatibility mode. The new one deletes all vendored packages and replaces them with equivalents. ncurses is the same as top-level ncurses package, so the issue requiring the workaround is gone.
