From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: convert data to a fixed-output derivation
Date: Tue, 17 Oct 2023 11:28:37 +0000
Message-ID: <261619.rc1361954069@nixpkgs.nixlore.dev>
In-Reply-To: <261619.rc1361951639@nixpkgs.nixlore.dev>
References: <261619@nixpkgs.nixlore.dev> <261619.rc1361951639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261619#discussion_r1361954069
X-GitHub-Login: mweinelt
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

We still don't have a uniform code style, so I don't see the point.
