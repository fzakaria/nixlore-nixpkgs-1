From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 17:25:32 +0000
Message-ID: <320783.rc1874536737@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874119897@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874119897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874536737
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +          assert tree is not None
> +      '')
> +    ];
> +  };
> +
> +  preCheck = ''
> +    # https://github.com/NixOS/nixpkgs/issues/255262
> +    rm -r ${snakeCaseName}

Sorry, I didn't mean for you to go through all the links. I was just pointing out that the solutions I found seem to involve some hacky workarounds for the `pytestCheckHook` behavior.

While I don't think this is directly related to the PR at hand, **I want to better understand the issue so I can explain it more clearly.** I am investigating right now.

At a high level, my current understanding, it that it is related to how `pytest` loads the tests. We want `pytest` to use the compiled version that contains the shared object, rather than the source version that is not yet ready to be used. And without removing this directory, `pytest` loads the sources.
