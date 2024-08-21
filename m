From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smatch: fix scan of standard headers, collect system headers
Date: Wed, 21 Aug 2024 01:32:01 +0000
Message-ID: <327513.rc1724168464@nixpkgs.nixlore.dev>
In-Reply-To: <327513.rc1724153513@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev> <327513.rc1724153513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513#discussion_r1724168464
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
> @@ -8,19 +8,36 @@
> [...]
> +    in substituteAll {
> +      src = ./fix_include_path.patch;
> +
> +      inherit clang libc;
> +    })
> +  ];
> +
> +  enableParallelBuilding = true;

I is `false` by default, *"some build systems with good support for parallel building including cmake, meson, and qmake will set it to true"*
> https://nixos.org/manual/nixpkgs/stable/#var-stdenv-enableParallelBuilding


without: `56.595s`, with: `9.964s`
