From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Sat, 17 Aug 2024 04:01:16 +0000
Message-ID: <324666.rc1720596945@nixpkgs.nixlore.dev>
In-Reply-To: <324666.rc1720132387@nixpkgs.nixlore.dev>
References: <324666@nixpkgs.nixlore.dev> <324666.rc1720132387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324666#discussion_r1720596945
X-GitHub-Login: smancill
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

No, it is broken. I think I will create a separate PR.

https://hydra.nixos.org/build/269319976
