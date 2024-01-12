From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Fri, 12 Jan 2024 00:10:40 +0000
Message-ID: <280382.rc1449568581@nixpkgs.nixlore.dev>
In-Reply-To: <280382@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1449568581
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-together/default.nix b/pkgs/applications/version-management/git-together/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = lib.optional stdenv.isDarwin Security;
> +
> +  preBuild = ''
> +    export OPENSSL_NO_VENDOR=1
> +    export OPENSSL_DIR="${openssl.dev}"
> +    export OPENSSL_LIB_DIR="${openssl.out}/lib"
> +  '';

```suggestion
  nativeBuildInputs = [pkg-config];

  buildInputs = [openssl] ++ lib.optional stdenv.isDarwin Security;

  OPENSSL_NO_VENDOR = true;

  OPENSSL_LIB_DIR=lib.mkIf stdenv.isDarwin (lib.getLib openssl);
```
I think this'll do it. The openssl library can be found on Linux by pkg-config.
Don't forget to also add pkg-config to the top.
