From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Mon, 25 Nov 2024 08:57:59 +0000
Message-ID: <358759.rc1856170631@nixpkgs.nixlore.dev>
In-Reply-To: <358759.rc1855951684@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev> <358759.rc1855951684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#discussion_r1856170631
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -180,6 +180,17 @@ let
>        ./qtwebengine-darwin-no-platform-check.patch
>        ./qtwebengine-mac-dont-set-dsymutil-path.patch
>        ./qtwebengine-darwin-checks.patch
> +    ] ++ lib.optionals stdenv.cc.isClang [

@emilazy What is the benefit of that? The current failure is very specific to clang and hiding the patch behind the conditional ensures that this pull request does not break on anything else and is easier to remove in the future in my opinion. Besides, I don't know if it will still build on gcc with linux since there harfbuzz seems to be dev-vendored: https://github.com/NixOS/nixpkgs/pull/358601#issuecomment-2495766115.

You are definitely more an expert when it comes to qt5 so I am fine to remove the conditional if you think that it is a better approach.
