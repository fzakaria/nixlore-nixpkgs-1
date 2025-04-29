From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: 0-unstable-2024-12-12 -> 0-unstable-2025-04-28
Date: Tue, 29 Apr 2025 16:14:37 +0000
Message-ID: <402757.rc2066911108@nixpkgs.nixlore.dev>
In-Reply-To: <402757.patch.3c30b72f6010@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev> <402757.patch.3c30b72f6010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757#discussion_r2066911108
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -55,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ])
>        }   \
>        --add-flags serve                                      \

> Is this normal? Where is it installing this to?
> 
> ```
> $ ./result/bin/dokieli --help
> Need to install the following packages:
> serve@14.2.4
> Ok to proceed? (y) 
> `

I think it is because of `serve` usage here. It doesn't appear in the dependencies either, so it must be attempting to install it at runtime. Let me see how to resolve that. It should not be normal
