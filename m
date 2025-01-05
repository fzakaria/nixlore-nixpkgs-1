From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 23:24:47 +0000
Message-ID: <370256.rc1903359999@nixpkgs.nixlore.dev>
In-Reply-To: <370256.rc1903358543@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev> <370256.rc1903358543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256#discussion_r1903359999
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastjet-contrib/package.nix b/pkgs/by-name/fa/fastjet-contrib/package.nix
> @@ -14,13 +14,19 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-2apGVg/f2FCC8gKlqc5kdo/gxZhmDwEyBqjJwX7NDzY=";
>    };
>  
> +  nativeBuildInputs = [
> +    fastjet # fastjet-config
> +  ];

Is there an advantage to this? We usually just include `pkg-config` rather than passing the full path to the build.

Though it does seem like it should probably be its own output or separate package.
