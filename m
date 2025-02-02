From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Sun, 02 Feb 2025 16:44:43 +0000
Message-ID: <378110.rc1938532352@nixpkgs.nixlore.dev>
In-Reply-To: <378110.rc1938520746@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.rc1938520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1938532352
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -26,6 +27,10 @@ buildGoModule rec {
>      podman
>    ];
>  
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];

> I'm sorry, but the documentation about addEnvHooks in the Nixpkgs Reference Manual is causing my brain to overflow. Is there any human-readable (or perhaps dummy-readable) explanation of how addEnvHooks works?

Good question. I basically based my hooks on other hooks. I couldn't find any good documentation for it either.

> The build succeeds despite the fact that `HOME=/homeless-shelter`. Presumably, the the exit code does not take `mkdir` failure into consideration.

I always use `nix build`, I never use `nix log` before. I had issues while making this PR and this is the reason why I don't understand what's going on here, using `nix build` doesn't make it fail.
