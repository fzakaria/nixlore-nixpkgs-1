From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Fri, 10 May 2024 09:20:16 +0000
Message-ID: <305538.rc1596509256@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1596495669@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1596495669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1596509256
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,191 @@
> [...]
> +    (lib.enableFeature withJMAP "jmap")
> +    (lib.enableFeature withNNTP "nntp")
> +    (lib.enableFeature withXapian "xapian")
> +    (lib.enableFeature withCalalarmd "calalarmd")
> +    (lib.withFeature withMySQL "mysql")
> +    (lib.withFeature withPgSQL "pgsql")
> +    (lib.withFeature withSQLite "sqlite")
> +  ];

You mean use lib.enableFeature and lib.withFeature to wrap all "with" and "enable" string?
