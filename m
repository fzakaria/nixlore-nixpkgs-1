From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Mon, 24 Feb 2025 12:39:02 +0000
Message-ID: <381255.rc1967567896@nixpkgs.nixlore.dev>
In-Reply-To: <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev> <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#discussion_r1967567896
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    setuptools
> +    setuptools-git-versioning
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ufbt \
> +      --set FBT_TOOLCHAIN_PATH ${flipperzero-toolchain}/opt/flipperzero-toolchain

```suggestion
    wrapProgram $out/bin/ufbt \
      --set-default FBT_TOOLCHAIN_PATH ${flipperzero-toolchain}/opt/flipperzero-toolchain
```
