From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Fri, 16 Aug 2024 17:41:25 +0000
Message-ID: <324666.rc1720132387@nixpkgs.nixlore.dev>
In-Reply-To: <324666@nixpkgs.nixlore.dev>
References: <324666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324666#discussion_r1720132387
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -38,7 +39,7 @@ buildPythonPackage rec {
>      "testVFSWithWAL"
>      # no lines in errout.txt
>      "testWriteUnraisable"
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin [ "testzzForkChecker" ];

It is weird that this test starts to fail now. Two days ago in #334484 `apsw` didn't have any issues for `aarch64-darwin`..
