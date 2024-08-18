From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: init at 7.0.14
Date: Sun, 18 Aug 2024 20:38:43 +0000
Message-ID: <335665.rc1721052150@nixpkgs.nixlore.dev>
In-Reply-To: <335665.patch.8315dc67e269@nixpkgs.nixlore.dev>
References: <335665@nixpkgs.nixlore.dev> <335665.patch.8315dc67e269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335665#discussion_r1721052150
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -48,15 +48,17 @@ let
> [...]
>      #"stemmer"  -- not nice to package yet (no versioning, no makefile, no shared libs).
>      #"valgrind" -- mongodb only requires valgrind.h, which is vendored in the source.
>      #"wiredtiger"
> -  ] ++ lib.optionals stdenv.isLinux [ "tcmalloc" ];
> +  ] ++ lib.optionals stdenv.isLinux [ "tcmalloc" ]
> +    ++ lib.optionals (lib.versionOlder version "7.0") [
> +      "pcre"
> +    ];

Is our PCRE too old or too new or something?
