From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 30 May 2025 15:47:58 +0000
Message-ID: <402102.rc2116167483@nixpkgs.nixlore.dev>
In-Reply-To: <402102.rc2116009002@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev> <402102.rc2116009002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#discussion_r2116167483
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1354,13 +1354,6 @@ self: super:
>      };
>    });
>  
> -  sessreg = super.sessreg.overrideAttrs (attrs: {
> -    preBuild = "sed -i 's|gcc -E|gcc -E -P|' man/Makefile";

the file gets created in the configure phase, however the created file does not have a `gcc -E` in it, so the sed command did nothing
