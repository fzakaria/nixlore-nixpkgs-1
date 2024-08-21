From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smatch: fix scan of standard headers, collect system headers
Date: Wed, 21 Aug 2024 01:11:28 +0000
Message-ID: <327513.rc1724153513@nixpkgs.nixlore.dev>
In-Reply-To: <327513.r2249360034@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev> <327513.r2249360034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513#discussion_r1724153513
X-GitHub-Login: Pandapip1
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

I believe that parallel building is enabled by default.
