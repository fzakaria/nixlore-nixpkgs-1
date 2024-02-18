From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Sun, 18 Feb 2024 20:55:36 +0000
Message-ID: <289757.rc1493842627@nixpkgs.nixlore.dev>
In-Reply-To: <289757.rc1493838116@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev> <289757.rc1493838116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#discussion_r1493842627
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoverdm/package.nix b/pkgs/by-name/re/recoverdm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  makeFlags = [
> +    "-C src"
> +  ] ++ lib.optional stdenv.isDarwin "LDFLAGS=-lcrypto";

I used `lcrypto` because in the old webpage of the project there was reported something like `For MacOS X users, add -lcrypto to LDFLAGS in Makefile.`. Currently I removed it as requested.
