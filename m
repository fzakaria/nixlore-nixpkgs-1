From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Tue, 19 Aug 2025 03:28:06 +0000
Message-ID: <425219.rc2283969490@nixpkgs.nixlore.dev>
In-Reply-To: <425219.rc2281487788@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.rc2281487788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2283969490
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -126,58 +153,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      pyqt6
> +      pyqt6-sip
> +      pyqt6-webengine
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      AVKit
> +      CoreAudio
> +    ];

Well, if `AVKit` isn't evaluating, we should just delete it.

I think pyqt6-webengine on darwin is known to be broken, and anki will probably be blocked on that https://github.com/NixOS/nixpkgs/issues/375059
