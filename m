From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 255.6 -> 256
Date: Fri, 07 Jun 2024 22:06:26 +0000
Message-ID: <315463.rc1631742064@nixpkgs.nixlore.dev>
In-Reply-To: <315463.patch.25a211f14346@nixpkgs.nixlore.dev>
References: <315463@nixpkgs.nixlore.dev> <315463.patch.25a211f14346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315463#discussion_r1631742064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -263,6 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace src/basic/path-util.h --replace "@defaultPathNormal@" "${placeholder "out"}/bin/"
> +    substituteInPlace src/basic/path-util.c --replace "@defaultPathNormal@" "${placeholder "out"}/bin/"

We should replace those with --replace-fail
