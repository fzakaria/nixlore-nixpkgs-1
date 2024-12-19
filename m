From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ani-cli: 4.8 -> 4.9
Date: Thu, 19 Dec 2024 10:20:28 +0000
Message-ID: <366140.rc1891562466@nixpkgs.nixlore.dev>
In-Reply-To: <366140.patch.2f5d7cc9c7f7@nixpkgs.nixlore.dev>
References: <366140@nixpkgs.nixlore.dev> <366140.patch.2f5d7cc9c7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366140#discussion_r1891562466
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -1,55 +1,45 @@
> [...]
> +    let player = []
> +        ++ lib.optional withMpv mpv
> +        ++ lib.optional withVlc vlc
> +        ++ lib.optional withIina iina;
> +    in [ gnugrep gnused curl fzf ffmpeg aria2 ]
> +      ++ player
> +      ++ lib.optional chromecastSupport catt
> +      ++ lib.optional syncSupport syncplay;

If a formatter is used, make sure that you're using nixfmt-rfc-style
