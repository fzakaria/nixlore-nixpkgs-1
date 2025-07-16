From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 16 Jul 2025 11:10:55 +0000
Message-ID: <371092.rc2210035980@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2207761312@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2207761312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2210035980
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -131,6 +131,8 @@ let
>        ""
>      else if targetPlatform.libc == "musl" then
>        "${sharedLibraryLoader}/lib/ld-musl-*"
> +    else if targetPlatform.libc == "mlibc" then
> +      "${sharedLibraryLoader}/lib/ld.so"

Not for Nixpkgs. Since everything is hardcoded store paths, we have no ABI concerns like other distros might have.
