From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.0.4 -> 1.1.0-unstable-2024-01-22
Date: Mon, 22 Jan 2024 13:23:08 +0000
Message-ID: <282448.rc1461856373@nixpkgs.nixlore.dev>
In-Reply-To: <282448.patch.205038b1f7a1@nixpkgs.nixlore.dev>
References: <282448@nixpkgs.nixlore.dev> <282448.patch.205038b1f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282448#discussion_r1461856373
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
> @@ -50,53 +62,66 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional soapy_source soapysdr
>      ++ lib.optionals plutosdr_source [ libiio libad9361 ]
> +    ++ lib.optionals usrp_source [ uhd boost ]
>      ++ lib.optional audio_sink rtaudio
>      ++ lib.optional portaudio_sink portaudio
>      ++ lib.optional m17_decoder codec2;
>  
>    cmakeFlags = lib.mapAttrsToList (k: v: "-D${k}=${if v then "ON" else "OFF"}") {

Could you please switch to using `lib.cmakeBool`?
