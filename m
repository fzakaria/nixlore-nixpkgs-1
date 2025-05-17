From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Sat, 17 May 2025 01:45:44 +0000
Message-ID: <387308.rc2093822597@nixpkgs.nixlore.dev>
In-Reply-To: <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r2093822597
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +        wrapProgram $out/bin/roc --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
> +      '';
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    valgrind
> +    llvmPackages.clang
> +  ];

```suggestion
  nativeCheckInputs = [
    writableTmpDirAsHomeHook
    llvmPackages.clang
  ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
```
