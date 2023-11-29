From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlog: make it build on mac
Date: Wed, 29 Nov 2023 12:02:44 +0000
Message-ID: <269770.rc1409183560@nixpkgs.nixlore.dev>
In-Reply-To: <269770.rc1408134677@nixpkgs.nixlore.dev>
References: <269770@nixpkgs.nixlore.dev> <269770.rc1408134677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269770#discussion_r1409183560
X-GitHub-Login: mkg20001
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

perhaps. do you know a cli to visualize a store dependency graph? with that i could check
