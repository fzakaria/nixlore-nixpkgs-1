From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Stockfish update: 16 -> 16.1
Date: Mon, 12 Aug 2024 10:56:51 +0000
Message-ID: <333634.rc1713539760@nixpkgs.nixlore.dev>
In-Reply-To: <333634.rc1713411677@nixpkgs.nixlore.dev>
References: <333634@nixpkgs.nixlore.dev> <333634.rc1713411677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333634#discussion_r1713539760
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stockfish/default.nix b/pkgs/games/stockfish/default.nix
> @@ -11,29 +11,38 @@ let
> [...]
> +    sha256 = "sha256-xTtjfJgEHF0SQT9Fw/9RLZA0Quh00jrIbihr7IYCm2U=";
>    };
>  
>    postUnpack = ''
>      sourceRoot+=/src
> -    echo ${nnue}
> -    cp "${nnue}" "$sourceRoot/${nnueFile}"
> +    echo ${nnueBig}

Apparently not, I tried removing it and the package still builds.

The `echo` was [already there](https://github.com/NixOS/nixpkgs/pull/333634/files/b8f7c30f68e5bb6b80c1be10d2934b621ead8209..4cfb5179495a6d2484e62666cb7604b2f071d52e#diff-92bcc9bd77c656dfdd19309d9131d3deff552008583b4504eb4636ac53be54a1L35) and it felt out of scope to remove it.
But I can do it here if you like.
