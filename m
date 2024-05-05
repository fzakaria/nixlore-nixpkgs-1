From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemixer: fix darwin libpulseaudio reference
Date: Sun, 05 May 2024 20:17:01 +0000
Message-ID: <309150.rc1590402709@nixpkgs.nixlore.dev>
In-Reply-To: <309150.patch.0cf7ac70fd08@nixpkgs.nixlore.dev>
References: <309150@nixpkgs.nixlore.dev> <309150.patch.0cf7ac70fd08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309150#discussion_r1590402709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/pulsemixer/default.nix b/pkgs/tools/audio/pulsemixer/default.nix
> @@ -22,7 +22,9 @@ stdenv.mkDerivation rec {
>  
>    postFixup = ''
>      substituteInPlace "$out/bin/pulsemixer" \
> -      --replace "libpulse.so.0" "$libpulseaudio/lib/libpulse.so.0"
> +      --replace "libpulse.so.0" "$libpulseaudio/lib/libpulse${

```suggestion
      --replace-fail "libpulse.so.0" "$libpulseaudio/lib/libpulse${
```
