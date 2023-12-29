From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `tailor-gui`: temporary fix for UI bugs
Date: Fri, 29 Dec 2023 16:22:25 +0000
Message-ID: <277548.rc1438324495@nixpkgs.nixlore.dev>
In-Reply-To: <277548.patch.63ab0ce560e2@nixpkgs.nixlore.dev>
References: <277548@nixpkgs.nixlore.dev> <277548.patch.63ab0ce560e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277548#discussion_r1438324495
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -46,6 +46,11 @@ stdenv.mkDerivation {
>      gtk4
>    ];
>  
> +  postFixup = ''
> +    wrapProgram $out/bin/tailor_gui \
> +      --set GDK_BACKEND "x11"
> +  '';

suggestion: leave a comment linking to https://github.com/AaronErhardt/tuxedo-rs/issues/46,
with a `TODO` to remove this when it has been fixed.
