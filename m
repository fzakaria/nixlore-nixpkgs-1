From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ani-cli: only add the player to the PATH as a fallback, format, add diniamo as a maintainer
Date: Tue, 17 Sep 2024 20:59:07 +0000
Message-ID: <339034.rc1764009945@nixpkgs.nixlore.dev>
In-Reply-To: <339034@nixpkgs.nixlore.dev>
References: <339034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339034#discussion_r1764009945
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -1,63 +1,72 @@
> [...]
> +  withIina ? false,
> +  chromecastSupport ? false,
> +  syncSupport ? false,
>  }:
>  
> -assert withMpv || withVlc || withIina;
> +let
> +  players = lib.optional withMpv mpv ++ lib.optional withVlc vlc ++ lib.optional withIina iina;

Why not use 
```suggestion
  players = [
    (lib.optional withMpv mpv)
    (lib.optional withVlc vlc)
    (lib.optional withIina iina)
  ];
```
