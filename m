From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:18:13 +0000
Message-ID: <350736.rc1814405894@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814222445@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814222445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814405894
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +      mkdir -p $out/share
> +      ln -s $out/lib/openjdk/include $out/include
> +      ln -s $out/lib/openjdk/man $out/share/man
> +    ''
> +    + lib.optionalString atLeast17 ''
> +
> +      # IDEs use the provided src.zip to navigate the Java codebase (https://github.com/NixOS/nixpkgs/pull/95081)
> +    ''

Because it was changed between `11.nix` and `17.nix`, and this affects the derivation hash.
