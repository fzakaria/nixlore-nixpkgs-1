From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:12:07 +0000
Message-ID: <350736.rc1814397948@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814193492@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814193492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814397948
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +        powerpc64le-linux = "ppc64le";
> +      }
> +      .${stdenv.system} or (throw "Unsupported platform ${stdenv.system}");
> +
> +  jdk-bootstrap' = jdk-bootstrap.override {
> +    # when building a headless jdk, also bootstrap it with a headless jdk
> +    gtkSupport = !headless;
> +  };

Ah, that is why the rebuilds weren’t fixed: I forgot to remove the override from the header. Fixed.
