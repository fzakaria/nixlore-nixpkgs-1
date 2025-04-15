From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: fix code-signing on Darwin
Date: Tue, 15 Apr 2025 12:44:00 +0000
Message-ID: <398849.rc2044442113@nixpkgs.nixlore.dev>
In-Reply-To: <398849.patch.b403bd0b59f1@nixpkgs.nixlore.dev>
References: <398849@nixpkgs.nixlore.dev> <398849.patch.b403bd0b59f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398849#discussion_r2044442113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -37,6 +38,12 @@ qtModule {
>      })
>      # add version specific QML import path
>      ./use-versioned-import-path.patch
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [

We should make this none linux conditional and eat the rebuilds in my opinion to notice when it no longer applies as I think all maintainers are not that deep into darwin.

Also nixfmt is unhappy.
