From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 01:54:20 +0000
Message-ID: <337261.rc1732017756@nixpkgs.nixlore.dev>
In-Reply-To: <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1732017756
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,74 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p "$out/bin/"
> +      cp widevine_fixup.py "$out/bin/"
> +    '';
> +  } else null;
> +
> +  src = if stdenv.isAarch64 then fetchurl {

```suggestion
  src = fetchurl (if stdenv.isAarch64 then {
    url = "https://commondatastorage.googleapis.com/chromeos-localmirror/distfiles/chromeos-lacros-arm64-squash-zstd-${lacrosVersion}";
    hash = "sha256-OKV8w5da9oZ1oSGbADVPCIkP9Y0MVLaQ3PXS3ZBLFXY=";
  } else {
    url = "https://dl.google.com/widevine-cdm/${version}-linux-x64.zip";
    hash = "sha256-lGTrSzUk5FluH1o4E/9atLIabEpco3C3gZw+y6H6LJo=";
    stripRoot = false;
  });
```
