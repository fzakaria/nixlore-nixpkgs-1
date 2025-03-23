From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sun, 23 Mar 2025 20:53:07 +0000
Message-ID: <386514.rc2009249048@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2009249048
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -257,6 +265,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    mesonCheckFlags = [ "--verbose" ];
>  
> +  preCheck = ''
> +    # Fontconfig error: No writable cache directories
> +    export HOME=$(mktemp -d)

1. This could use `writableTmpDirAsHomeHook` in `nativeCheckInputs`
2. Does it actually need a writable home, or could you use a writable `XDG_CACHE_HOME` instead?
