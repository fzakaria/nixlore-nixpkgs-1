From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tpm2-pytss: fix cross-compilation
Date: Wed, 10 Apr 2024 16:48:27 +0000
Message-ID: <303009.rc1559785918@nixpkgs.nixlore.dev>
In-Reply-To: <303009.patch.bd17c30c7578@nixpkgs.nixlore.dev>
References: <303009@nixpkgs.nixlore.dev> <303009.patch.bd17c30c7578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303009#discussion_r1559785918
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -32,10 +36,22 @@ buildPythonPackage rec {
> [...]
> +    # pytss will regenerate files from headers of tpm2-tss.
> +    # Those headers are fed through a compiler via pycparser. pycparser expects `cpp`
> +    # to be in the path.
> +    # This is put in the path via stdenv when not cross-compiling, but this is absent
> +    # when cross-compiling is turned on.
> +    # This patch changes the call to pycparser.preprocess_file to provide the name
> +    # of the cross-compiling cpp
> +    ./cross.patch

```suggestion
    (substituteAll {
      src = ./cross.patch;
      CROSS_PREFIX = stdenv.hostPlatform.config;
    })
```

No need to `sed` in this way (try this yourself first)
