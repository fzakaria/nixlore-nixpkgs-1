From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wtfutil: rename wtf to wtfutil
Date: Sun, 02 Mar 2025 07:20:09 +0000
Message-ID: <386150.rc1976558090@nixpkgs.nixlore.dev>
In-Reply-To: <386150.rc1976466727@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev> <386150.rc1976466727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150#discussion_r1976558090
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
> @@ -25,24 +27,36 @@ buildGoModule rec {
> [...]
> +  '';
> +
>    postInstall = ''
>      mv "$out/bin/wtf" "$out/bin/wtfutil"
>      wrapProgram "$out/bin/wtfutil" --prefix PATH : "${ncurses.dev}/bin"
>    '';
>  
> +  doInstallCheck = false; # FIXME: ERROR Could not create the '~/.config/wtf/' directory.

Huh, that's strange. I double-checked that this works for your changes locally before replying.
