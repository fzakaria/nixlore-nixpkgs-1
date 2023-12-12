From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Tue, 12 Dec 2023 07:34:27 +0000
Message-ID: <263214.rc1423553787@nixpkgs.nixlore.dev>
In-Reply-To: <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1423553787
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-9n0Gp9+fmTM/shgWC8zpwt1pic9BrvDubOt7f+ZDMeE=";
> +  };
> +
> +  buildInputs = [ uthash ];
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ]
> +    ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [ check ];

```suggestion
    ++ lib.optionals finalAttrs.finalPackage.doCheck [ check ];
```
