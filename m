From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 5.4.2 -> 5.4.4
Date: Tue, 23 Jan 2024 00:53:54 +0000
Message-ID: <280495.rc1462603581@nixpkgs.nixlore.dev>
In-Reply-To: <280495.patch.dbd66e11cc09@nixpkgs.nixlore.dev>
References: <280495@nixpkgs.nixlore.dev> <280495.patch.dbd66e11cc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280495#discussion_r1462603581
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
> @@ -1,15 +1,19 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
> -    hash = "sha256-t9wFOKGmy/mGFtETv1EkturAM4Swq1q/zoegpQ7dcrc=";
> +    hash = "sha256-FvYC4UioPij8t48CkFxuxJedOOPOf7Gw8cFj99Eyfbo=";
> +  } // {
> +    # To help nix-update generating correct Diff url:
> +    rev = "refs/tags/v${version}";
>    };

This looks too hacky. Does `gitUpdater` with `url` and `rev-prefix` work?
