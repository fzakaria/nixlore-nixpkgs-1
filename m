From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: build with `apple-sdk_15`, propagate `apple-sdk_12`
Date: Sat, 12 Oct 2024 02:43:11 +0000
Message-ID: <348027.rc1797534993@nixpkgs.nixlore.dev>
In-Reply-To: <348027.patch.19d35002e4c9@nixpkgs.nixlore.dev>
References: <348027@nixpkgs.nixlore.dev> <348027.patch.19d35002e4c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348027#discussion_r1797534993
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -171,8 +172,9 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libinput) [
>      libinput
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    apple-sdk_11
> -    (darwinMinVersionHook "11.0")
> +    # Per <https://doc.qt.io/qt-6/macos.html#supported-versions>.
> +    apple-sdk_15
> +    (darwinMinVersionHook "12.0")

Now that I think about it, this hook isn’t needed. The propagated hook does the same thing. Maybe there should be a comment to that effect? (That the propagated SDK and hook are setting the minimum version even though Qt itself is building with a newer SDK version.)
