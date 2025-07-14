From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnpypp: init at 0-unstable-2025-06-22
Date: Mon, 14 Jul 2025 20:49:30 +0000
Message-ID: <422095.rc2205793428@nixpkgs.nixlore.dev>
In-Reply-To: <422095.patch.1d7f1c633b92@nixpkgs.nixlore.dev>
References: <422095@nixpkgs.nixlore.dev> <422095.patch.1d7f1c633b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422095#discussion_r2205793428
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnpypp/package.nix b/pkgs/by-name/cn/cnpypp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    range-v3
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CNPYPP_SPAN_IMPL" "BOOST")
> +  ];
> +
> +  doCheck = true;

```suggestion
  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```

This needs a guard for cross-compilation
