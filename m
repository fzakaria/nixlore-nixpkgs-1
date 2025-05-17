From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Sat, 17 May 2025 01:48:13 +0000
Message-ID: <387308.rc2093823598@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc2093822597@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc2093822597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r2093823598
X-GitHub-Login: SigmaSquadron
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

Ah, interesting that `broken` takes precedence in this case. I still don't think it'll work, since `glibc` will cause the derivation to either become `null` or break when `glibcPath` tries to parse a `null` value.

`valgrind` should also switch that darwin check to `meta.badPlatforms`.
