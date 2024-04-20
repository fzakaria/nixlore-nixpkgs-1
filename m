From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix missing dependencies in __sandboxProfile and __impureHostDeps
Date: Sat, 20 Apr 2024 13:54:43 +0000
Message-ID: <291456.rc1573291823@nixpkgs.nixlore.dev>
In-Reply-To: <291456.rc1503432237@nixpkgs.nixlore.dev>
References: <291456@nixpkgs.nixlore.dev> <291456.rc1503432237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291456#discussion_r1573291823
X-GitHub-Login: doronbehar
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

> The only other uses of `dependencies` and `propogatedDependencies` are down below:
> 
> [#291456 (files)](https://github.com/NixOS/nixpkgs/pull/291456/files#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160R399-R411)
> 
> I really wish the GitHub PR UI let me comment on them to highlight them.

So you are approving the changes, but are you implying something needs to change in these lines? I'm not sure I understand.
