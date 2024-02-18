From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Sun, 18 Feb 2024 20:24:19 +0000
Message-ID: <289757.rc1493838116@nixpkgs.nixlore.dev>
In-Reply-To: <289757.patch.f29636e5c20b@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev> <289757.patch.f29636e5c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#discussion_r1493838116
X-GitHub-Login: ghost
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

with patch darwin compiles bug generates a linker error as it can't find `-lcrypto`. i removed it and build succeeded so don't think this is necessary.
