From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Fri, 05 Jan 2024 10:16:00 +0000
Message-ID: <278750.rc1442704136@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1442411137@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1442411137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1442704136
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

Yes, basically there is a default user configuration that you can override. And you need to specify a default one. With this, it will replace the default location of "scalpel.conf" with the one that is in the share folder of the package. 
Feel free to tell me if there as better place to put this configuration file.
