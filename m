From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Tue, 14 Nov 2023 12:57:15 +0000
Message-ID: <267069.rc1392547160@nixpkgs.nixlore.dev>
In-Reply-To: <267069.r1729673839@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev> <267069.r1729673839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#discussion_r1392547160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-utils/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-utils/default.nix
> @@ -30,6 +43,7 @@ stdenv.mkDerivation rec {
>    postFixup = ''
>      mv $out/bin/alsa-info.sh $out/bin/alsa-info
>      wrapProgram $out/bin/alsa-info --prefix PATH : "${lib.makeBinPath [ which pciutils ]}"
> +    wrapProgram $out/bin/aplay --set ALSA_PLUGIN_DIR ${plugin-dir}

```suggestion
    wrapProgram $out/bin/aplay --set-default ALSA_PLUGIN_DIR ${plugin-dir}
```
just in case to make this overwritable
