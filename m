From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: fix library linking on darwin
Date: Fri, 21 Feb 2025 16:26:26 +0000
Message-ID: <383983.rc1965816358@nixpkgs.nixlore.dev>
In-Reply-To: <383983.patch.ee804fbdb27a@nixpkgs.nixlore.dev>
References: <383983@nixpkgs.nixlore.dev> <383983.patch.ee804fbdb27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383983#discussion_r1965816358
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>    # Make sure that libqscintilla2.so is available in $out/lib since it is expected
>    # by some packages such as sqlitebrowser
>    postFixup = ''
> -    ln -s $out/lib/libqscintilla2_qt5.so $out/lib/libqscintilla2.so
> +    ln -s $out/lib/libqscintilla2_qt5${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libqscintilla2${stdenv.hostPlatform.extensions.sharedLibrary}

Could we make this a bit more readable by having something like:

```nix
let
  libExt = stdenv.hostPlatform.extensions.sharedLibrary;
in
```

at the top of the file?

(not a blocker if you don't think it's an improvement)
