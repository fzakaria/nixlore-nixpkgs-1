From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlog: make it build on mac
Date: Tue, 28 Nov 2023 17:30:07 +0000
Message-ID: <269770.rc1408134677@nixpkgs.nixlore.dev>
In-Reply-To: <269770.patch.e3cb52705252@nixpkgs.nixlore.dev>
References: <269770@nixpkgs.nixlore.dev> <269770.patch.e3cb52705252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269770#discussion_r1408134677
X-GitHub-Login: nicoonoclaste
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

Maybe add a comment clarifying why `cups` is needed on darwin?
