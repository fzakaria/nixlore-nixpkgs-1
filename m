From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix missing dependencies in __sandboxProfile and __impureHostDeps
Date: Sat, 20 Apr 2024 22:32:16 +0000
Message-ID: <291456.rc1573448036@nixpkgs.nixlore.dev>
In-Reply-To: <291456.rc1503432237@nixpkgs.nixlore.dev>
References: <291456@nixpkgs.nixlore.dev> <291456.rc1503432237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291456#discussion_r1573448036
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -317,25 +317,28 @@ else let
>      ]
>    ];
>  
> +  allDependencies = concatLists (concatLists dependencies);
> +  allPropagatedDependencies = concatLists (concatLists propagatedDependencies);

No, I'm griping about the GitHub code review UI that doesn't let me leave informative comments for other reviewers, who may be seeking out how to understand this change. Apologies for a confusing message.
