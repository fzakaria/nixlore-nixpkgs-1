From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 23:15:02 +0000
Message-ID: <370256.rc1903358543@nixpkgs.nixlore.dev>
In-Reply-To: <370256.patch.f01beefa3d3d@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev> <370256.patch.f01beefa3d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256#discussion_r1903358543
X-GitHub-Login: uninsane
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

```suggestion
  configureFlags = [
    "--fastjet-config=${lib.getExe' (lib.getDev fastjet) "fastjet-config"}"
  ];
```

i would hope similar options exist for `fltk-config` users too
