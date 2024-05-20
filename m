From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic-qt: build from Git source to avoid mutable tarball
Date: Mon, 20 May 2024 11:29:45 +0000
Message-ID: <312997.rc1606639035@nixpkgs.nixlore.dev>
In-Reply-To: <312997.rc1606121531@nixpkgs.nixlore.dev>
References: <312997@nixpkgs.nixlore.dev> <312997.rc1606121531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312997#discussion_r1606639035
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
> @@ -107,24 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
>        gimp-plugin = gimpPlugins.gmic;
>        inherit cimg gmic;
>      };
> -
> -    updateScript = writeShellScript "gmic-qt-update-script" ''

Actually this is one of the edge cases that `gitUpdater` does not handle. If I add that `updateScript` then it tries to "update" it to version 2.2.0 rather than keeping the version at 3.3.5

So please use `nix-update-script` unless there is an option/argument for `gitUpdater` to fix that
