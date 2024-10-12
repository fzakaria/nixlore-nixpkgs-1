From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: build with `apple-sdk_15`, propagate `apple-sdk_12`
Date: Sat, 12 Oct 2024 02:53:28 +0000
Message-ID: <348027.rc1797536107@nixpkgs.nixlore.dev>
In-Reply-To: <348027.rc1797534993@nixpkgs.nixlore.dev>
References: <348027@nixpkgs.nixlore.dev> <348027.rc1797534993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348027#discussion_r1797536107
X-GitHub-Login: emilazy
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

Yeah, makes sense, and I can do that. A possible alternative would be to define this stuff in a `let` at the top so that the target and build version are defined together and we can have only one comment linking to the place to look for updates; what do you think of that? It would also be more prominent so that we’re less likely to forget to bump it in future.
