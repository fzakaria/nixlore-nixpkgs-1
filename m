From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Thu, 09 May 2024 22:30:42 +0000
Message-ID: <305538.rc1596058479@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1596058479
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +      "--enable-backup"
> +      "--enable-replication"
> +      "--enable-unit-tests"
> +      "--with-pidfile=/run/cyrus/master.pid"
> +      "--with-zlib=${zlib}"
> +      "--with-libcap=${libcap}"
> +    ]
> +    ++ lib.optional (withHttp || withCalalarmd || withJMAP) "--enable-http"

Use this for every optional feature
```suggestion
    ++ lib.withFeature (withHttp || withCalalarmd || withJMAP) "http"
```
