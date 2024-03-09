From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: fix .desktop
Date: Sat, 09 Mar 2024 01:58:42 +0000
Message-ID: <294386.rc1518455725@nixpkgs.nixlore.dev>
In-Reply-To: <294386.rc1518443810@nixpkgs.nixlore.dev>
References: <294386@nixpkgs.nixlore.dev> <294386.rc1518443810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294386#discussion_r1518455725
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
> @@ -98,7 +98,7 @@ buildDotnetModule rec {
>      install -D ../misc/Logo.svg $out/share/icons/hicolor/scalable/apps/Ryujinx.svg
>  
>      substituteInPlace $out/share/applications/Ryujinx.desktop \
> -      --replace "Ryujinx %f" "$out/bin/Ryujinx %f"
> +      --replace "Ryujinx.sh %f" "$out/bin/Ryujinx.sh %f"

Ryujinx.sh is a wrapper script. We might want to add it (it sets an environment variable, see [the source](https://github.com/Ryujinx/Ryujinx/blob/master/distribution/linux/Ryujinx.sh)) but don't currently
