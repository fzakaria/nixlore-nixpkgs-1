From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Sat, 02 Dec 2023 17:26:04 +0000
Message-ID: <269415.rc1412842572@nixpkgs.nixlore.dev>
In-Reply-To: <269415.patch.f4e7e4a19bb2@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev> <269415.patch.f4e7e4a19bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#discussion_r1412842572
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -350,14 +350,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ++ (lib.optional (lib.versionAtLeast version "6" && lib.versionOlder version "6.1")
>        { # this can be removed post 6.1
>          name = "fix_aacps_tablegen";
>          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/814178f92647be2411516bbb82f48532373d2554";
>          hash = "sha256-FQV9/PiarPXCm45ldtCsxGHjlrriL8DKpn1LaKJ8owI=";
>        }
> -    ));
> +    ))) ++ lib.optionals (lib.versionAtLeast version "5" && lib.versionOlder version "6.1") [ ./remove_force_icc_lut.patch ];

Nit:

```suggestion
    ))) ++ lib.optionals (lib.versionAtLeast version "5" && lib.versionOlder version "6.1") [
      ./remove_force_icc_lut.patch
    ];
```

(Makes patches for future patch additions cleaner.)
