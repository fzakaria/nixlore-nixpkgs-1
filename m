From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: convert data to a fixed-output derivation
Date: Tue, 17 Oct 2023 11:27:34 +0000
Message-ID: <261619.rc1361952977@nixpkgs.nixlore.dev>
In-Reply-To: <261619.rc1361951639@nixpkgs.nixlore.dev>
References: <261619@nixpkgs.nixlore.dev> <261619.rc1361951639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261619#discussion_r1361952977
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -65,8 +53,14 @@ let
> [...]
> +      inherit pname version meta;
> +    }
> +    ''
> +      mkdir -p "$out/share/mbrola"
> +      ln -s '${voices}/data' "$out/share/mbrola/voices"
> +      ln -s '${bin}/bin' "$out/"
> +    ''
> +

Ah yeah well, I don't care about what code style will be there, so if this is preferred 🤷🏽  (i.e. will wait for opinions of others)
