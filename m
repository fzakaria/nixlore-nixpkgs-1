From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: Backport patch to fix qmlsc crash on "if + for"
Date: Sun, 20 Apr 2025 12:13:54 +0000
Message-ID: <398296.rc2051710168@nixpkgs.nixlore.dev>
In-Reply-To: <398296.rc2051709388@nixpkgs.nixlore.dev>
References: <398296@nixpkgs.nixlore.dev> <398296.rc2051709388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398296#discussion_r2051710168
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -37,6 +38,12 @@ qtModule {
>      })
>      # add version specific QML import path
>      ./use-versioned-import-path.patch
> +    # Backport patch to fix qmlsc crash on "if + for"
> +    # FIXME: remove for 6.9.1
> +    (fetchpatch2 {

#400322
