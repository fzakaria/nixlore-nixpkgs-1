From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: do not build unit tests without doCheck
Date: Mon, 16 Sep 2024 14:07:50 +0000
Message-ID: <342315.rc1761236893@nixpkgs.nixlore.dev>
In-Reply-To: <342315.rc1761219894@nixpkgs.nixlore.dev>
References: <342315@nixpkgs.nixlore.dev> <342315.rc1761219894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342315#discussion_r1761236893
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -83,6 +83,8 @@ in stdenv'.mkDerivation (finalAttrs: {
>      # Don't bundle qt qml files, relevant really only for darwin, but we set
>      # this for all platforms anyway.
>      "-DMUE_COMPILE_INSTALL_QTQML_FILES=OFF"
> +    # Don't build unit tests unless we are going to run them.
> +    "-DMUSE_ENABLE_UNIT_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"

I am applying the intention of cmake setup-hook:
https://github.com/NixOS/nixpkgs/blob/24.05/pkgs/by-name/cm/cmake/setup-hook.sh#L105-L108
