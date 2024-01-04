From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Thu, 04 Jan 2024 19:50:33 +0000
Message-ID: <267069.rc1442185876@nixpkgs.nixlore.dev>
In-Reply-To: <267069.patch.58ad5afdecee@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev> <267069.patch.58ad5afdecee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#discussion_r1442185876
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
> @@ -30,6 +58,7 @@ stdenv.mkDerivation rec {
>    postFixup = ''
>      mv $out/bin/alsa-info.sh $out/bin/alsa-info
>      wrapProgram $out/bin/alsa-info --prefix PATH : "${lib.makeBinPath [ which pciutils ]}"
> +    wrapProgram $out/bin/aplay --set-default ALSA_PLUGIN_DIR ${plugin-dir}

I'm wondering if it wouldn't have been better to do this in a wrapper derivation. Now I have to recompile alsa-utils to have avoid a QT dependency (I have alsa on a headless system with very very small storage).
