From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 15:26:51 +0000
Message-ID: <273740.rc1426874774@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1426831869@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1426831869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1426874774
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +symlinkJoin {
> +
> +  inherit pname version name meta;
> +
> +  paths = [ tectonic ];
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +  passthru = { inherit biber; };

Oh sorry, I was confused by your previous, previous comment. Now I understand and it makes sense. Fixed.
