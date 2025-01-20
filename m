From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/readeck + nixos/readeck: init
Date: Mon, 20 Jan 2025 20:48:03 +0000
Message-ID: <370354.rc1922834951@nixpkgs.nixlore.dev>
In-Reply-To: <370354.patch.0be7395f95ef@nixpkgs.nixlore.dev>
References: <370354@nixpkgs.nixlore.dev> <370354.patch.0be7395f95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370354#discussion_r1922834951
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    "osusergo"
> +    "sqlite_omit_load_extension"
> +    "sqlite_foreign_keys"
> +    "sqlite_json1"
> +    "sqlite_fts5"
> +    "sqlite_secure_delete"
> +  ];
> +

I think you should include ldflags for version information

```suggestion

  ldflags = [
    "-X"
    "codeberg.org/readeck/readeck/configs.version=${version}"
  ];
```
