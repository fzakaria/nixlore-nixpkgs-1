From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: init at 0.7.0 take 2
Date: Thu, 29 Feb 2024 22:16:10 +0000
Message-ID: <291744.rc1508256273@nixpkgs.nixlore.dev>
In-Reply-To: <291744.patch.52b3f4602cc5@nixpkgs.nixlore.dev>
References: <291744@nixpkgs.nixlore.dev> <291744.patch.52b3f4602cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291744#discussion_r1508256273
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "--release"
> +    "--package" "tabby"
> +  ] ++ lib.optional nvidia [
> +    "--features" "cuda"
> +  ];
> +
> +  OPENSSL_NO_VENDOR = 1;
> +

Does `tabby --version` show anything meaningful? We probably need to add overrides to make that work.
