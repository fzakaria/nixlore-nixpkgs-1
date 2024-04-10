From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11-provider: init at 0.3
Date: Wed, 10 Apr 2024 05:58:49 +0000
Message-ID: <300411.rc1558888086@nixpkgs.nixlore.dev>
In-Reply-To: <300411.patch.473fd691a9e7@nixpkgs.nixlore.dev>
References: <300411@nixpkgs.nixlore.dev> <300411.patch.473fd691a9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300411#discussion_r1558888086
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [ openssl nss p11-kit ];
> +  nativeBuildInputs = [ autoconf autoconf-archive automake pkg-config libtool ];
> +
> +  # don't add SoftHSM to here: https://github.com/openssl/openssl/issues/22508
> +  nativeCheckInputs = [ p11-kit.bin opensc nss.tools gnutls openssl.bin expect ];
> +
> +  postPatch = ''
> +    patchShebangs .

```suggestion
    patchShebangs --build .
```

Are you patching the build time scripts?
