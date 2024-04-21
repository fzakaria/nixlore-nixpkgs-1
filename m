From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sun, 21 Apr 2024 02:50:32 +0000
Message-ID: <304349.rc1573547330@nixpkgs.nixlore.dev>
In-Reply-To: <304349.rc1573354715@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.rc1573354715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1573547330
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -178,68 +193,181 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +                     "conf_data.set_quoted('CONFIGURATION', '<ommited>')"
> +    ''
> +    # A trick to patchShebang everything except mpv_identify.sh
> +    ''pushd TOOLS''
> +    ''mv mpv_identify.sh mpv_identify''
> +    ''patchShebangs *.py *.sh''
> +    ''mv mpv_identify mpv_identify.sh''
> +    ''popd''

I have mixed feelings about this. The indentation of multiline strings is less than good.
