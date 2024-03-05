From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: 0.8.1 -> 0.9.0
Date: Tue, 05 Mar 2024 14:59:18 +0000
Message-ID: <293414.rc1512976147@nixpkgs.nixlore.dev>
In-Reply-To: <293414.patch.1c85d220c969@nixpkgs.nixlore.dev>
References: <293414@nixpkgs.nixlore.dev> <293414.patch.1c85d220c969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293414#discussion_r1512976147
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/taplo/default.nix b/pkgs/development/tools/taplo/default.nix
> @@ -1,24 +1,32 @@
> [...]
> -  buildInputs = lib.optional stdenv.isDarwin Security;
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optional stdenv.isDarwin Security;

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
  Security
];
```

Since `buildInputs` is a list, maybe it would be better to use `lib.optionals` ?
