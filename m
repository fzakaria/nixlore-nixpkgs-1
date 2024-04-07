From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sun, 07 Apr 2024 21:05:48 +0000
Message-ID: <288644.rc1555086566@nixpkgs.nixlore.dev>
In-Reply-To: <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1555086566
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    libedit
> +  ];
> +
> +  preConfigure = ''
> +    # Comment out zluda_blaslt in Cargo.toml
> +    sed -i '/zluda_blaslt/d' Cargo.toml
> +    # TODO: investigate test failure (the test seems to require build time env vars that aren't set on linux?)
> +    rm zluda_inject/tests/inject.rs

A reference to a more detailed documentation of the errors is desirable. A gist with the build logs or, better yet, a github issue. A very short textual description of the issue so people can't get the idea without opening the link.

E.g.

- "seems to require build time env vars that aren't set on linux" -> "[seems to ]require(s) variables X and Y during ZZZZ"
- "Comment out zluda_blaslt in Cargo.toml" -> "zluda_blaslt used upstream for XXXX, disabled because YYYY (link to the issue)"
