From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rifiuti: init at 20040505_1
Date: Thu, 25 Apr 2024 05:43:52 +0000
Message-ID: <289762.rc1578899888@nixpkgs.nixlore.dev>
In-Reply-To: <289762.patch.b4d35e2746f8@nixpkgs.nixlore.dev>
References: <289762@nixpkgs.nixlore.dev> <289762.patch.b4d35e2746f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289762#discussion_r1578899888
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rifiuti/package.nix b/pkgs/by-name/ri/rifiuti/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      url = "https://salsa.debian.org/pkg-security-team/rifiuti/-/raw/5bd48acbcb63cee324556c4ec29750ce1e41755c/debian/patches/use-CC-and-abort-on-error.patch";
> +      hash = "sha256-aj1ubNMzzpBAyyEN/+zcdC0oC5eYBSDte7wR8isIyMw=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/Makefile \
> +      --replace gcc cc

```suggestion
      --replace-fail gcc cc
```
