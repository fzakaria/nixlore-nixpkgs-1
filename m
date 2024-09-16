From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: use wrapGAppsHook3 on Linux only
Date: Mon, 16 Sep 2024 14:07:58 +0000
Message-ID: <342316.rc1761237118@nixpkgs.nixlore.dev>
In-Reply-To: <342316.patch.ca3e16048d12@nixpkgs.nixlore.dev>
References: <342316@nixpkgs.nixlore.dev> <342316.patch.ca3e16048d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342316#discussion_r1761237118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -103,14 +103,16 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
>      cmake
>      qttools
>      pkg-config
>      ninja
> +  ] ++ lib.optionals stdenv.isLinux [
> +    # Since https://github.com/musescore/MuseScore/pull/13847/commits/685ac998
> +    # GTK3 is needed for file dialogs. Fixes crash with No GSettings schemas error.
> +    wrapGAppsHook3

You add it twice?
