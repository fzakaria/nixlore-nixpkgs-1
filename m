From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmlive: rollback ffmpeg and add mime desktop
Date: Mon, 24 Feb 2025 22:11:53 +0000
Message-ID: <384589.rc1968488774@nixpkgs.nixlore.dev>
In-Reply-To: <384589.patch.06309a1c6c19@nixpkgs.nixlore.dev>
References: <384589@nixpkgs.nixlore.dev> <384589.patch.06309a1c6c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384589#discussion_r1968488774
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
> @@ -2,14 +2,22 @@
> [...]
> -  ffmpeg,
> +  ffmpeg_6,
>    nodejs,
>  }:
>  
> +let
> +  desktop = fetchurl {
> +    url = "https://github.com/THMonster/Revda/blob/e1c236f6f940443419b6202735b6f8a0c9cdbe8b/misc/dmlive-mime.desktop";

Shall we package revda instead? Having the .desktop without revda doesn't sound that useful.
