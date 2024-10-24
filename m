From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 14:18:22 +0000
Message-ID: <350736.rc1815084249@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1815075995@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1815075995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1815084249
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,660 @@
> [...]
> +        "x86_64-linux"
> +        "aarch64-linux"
> +      ]
> +      ++ lib.optionals atLeast11 [
> +        "armv7l-linux"
> +        "armv6l-linux"
> +        "powerpc64le-linux"
> +      ];

Would you be up for rebasing your PR after this one merges? I’d be happy to review and merge it then (though I don’t have hardware to test it out). I’ve tried to keep this PR strictly to changes that result in no change in the resulting derivations and `meta`s here in order to separate *organizing the current state of things* from *deciding what the state of things ought to be*; keeping it purely mechanical means that this PR can’t be responsible for any regressions, should never need to be reverted, and doesn’t express any policy other than “copy‐pasted code is bad”. Not that I expect adding RISC‐V support would lead to any of those, which is why I’m happy to hit the merge button after :)
