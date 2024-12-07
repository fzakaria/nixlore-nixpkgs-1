From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: add Darwin support
Date: Sat, 07 Dec 2024 04:12:48 +0000
Message-ID: <361956.rc1874243728@nixpkgs.nixlore.dev>
In-Reply-To: <361956.rc1870629580@nixpkgs.nixlore.dev>
References: <361956@nixpkgs.nixlore.dev> <361956.rc1870629580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361956#discussion_r1874243728
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
> @@ -32,32 +32,48 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      runHook preInstall
> +    ''
> +    + (
> +      if stdenv.isDarwin then
> +        ''
> +          install -d $out/Applications
> +          mv oscar/OSCAR.app $out/Applications

From a macOS perspective this seems like an unusual thing to do, and it would make more sense to me to remove the `mainProgram` attribute on Darwin. I haven't really been keeping up with nixpkgs lately, so if that's the convention then I don't mind doing so. The one thing I found when searching ([`mainProgram` for Mac OS Apps](https://discourse.nixos.org/t/mainprogram-for-mac-os-apps/17121)) made it seem like macOS wasn't really considered when implementing the mainProgram feature, and also didn't arrive at a conclusion for what to do in this case.
