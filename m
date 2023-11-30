From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlog: make it build on mac
Date: Thu, 30 Nov 2023 03:26:58 +0000
Message-ID: <269770.rc1410112839@nixpkgs.nixlore.dev>
In-Reply-To: <269770.rc1408134677@nixpkgs.nixlore.dev>
References: <269770@nixpkgs.nixlore.dev> <269770.rc1408134677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269770#discussion_r1410112839
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qlog/default.nix b/pkgs/applications/radio/qlog/default.nix
> @@ -35,7 +40,9 @@ stdenv.mkDerivation rec {
>      qtwebchannel
>      hamlib
>      qtkeychain
> -  ];
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    cups

There are a few mentions of `cups` in `qt6`, not propagated, probably because the dependency on `cups` is very optional.
