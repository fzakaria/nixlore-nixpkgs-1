From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie-media-player-applet: 1.0.1 -> 1.1.1
Date: Fri, 08 Nov 2024 14:09:05 +0000
Message-ID: <354308.rc1834463321@nixpkgs.nixlore.dev>
In-Reply-To: <354308.patch.dd59f2cfe919@nixpkgs.nixlore.dev>
References: <354308@nixpkgs.nixlore.dev> <354308.patch.dd59f2cfe919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354308#discussion_r1834463321
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
> @@ -34,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace meson.build --replace-fail "/usr" "$out"
> -    substituteInPlace meson_post_install.py --replace-fail '"/", "usr"' "\"$out\""
> +    substituteInPlace meson_post_install.py --replace-fail MESON_INSTALL_PREFIX out

Hmmm, I think this substitution actually does nothing? :thinking: 

![](https://github.com/user-attachments/assets/c6977e41-b51e-4305-b0fb-bd5a70970f07)
