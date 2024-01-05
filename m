From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Fri, 05 Jan 2024 16:36:50 +0000
Message-ID: <278750.rc1443099721@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1442411137@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1442411137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1443099721
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    automake
> +    libtool
> +    tre
> +  ];
> +
> +  postPatch = ''
> +    sed -i \
> +      -e 's|#define\s*SCALPEL_DEFAULT_CONFIG_FILE\s.*"scalpel.conf"|#define SCALPEL_DEFAULT_CONFIG_FILE "${placeholder "out"}/share/scalpel/scalpel.conf"|' \

> This is fine.
> 
> Maybe the only concern my paranoid side would point out is if this default config file is not referring to dangerous paths, or if any syntax errors on this file would prevent the whole program to run.

I've checked and it isn't, basically it's just parsed and used by the program for certain settings, the program will not alter the configuration file. The user can also provide another configuration by passing it as a command line argument. This is just the default one.

About the syntax error, the default configuration doesn't contain any, as it's copied from the source repo directly. If the users decides to alter the configuration or to pass one that contains syntax error, there is error handling in the program, so it won't crash or anything, just display a message with what's wrong in the configuration file and exit.
