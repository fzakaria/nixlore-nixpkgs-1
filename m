From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 12:58:03 +0000
Message-ID: <354161.rc1832638973@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832616030@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832616030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832638973
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -97,34 +84,38 @@ stdenv.mkDerivation rec {
> [...]
> +      categories = [ "Network" ];
> +    })
> +  ];
> +
> +  qtWrapperArgs = [
> +    # wayland is currently broken, remove when TS3 fixes that
> +    "--set QT_QPA_PLATFORM xcb"
> +    "--set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb"

I was not aware that libredirect is a Nixpkgs-specific thing. The application appears to be working fine without it to me. How would this manifest?
