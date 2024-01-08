From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Mon, 08 Jan 2024 17:59:00 +0000
Message-ID: <278522.rc1445084697@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1445084697
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,23 @@ in {
>  
>    nixpkgsVersion = builtins.trace "`lib.nixpkgsVersion` is deprecated, use `lib.version` instead!" version;
>  
> +  /* The output path of a derivation to fetch this nixpkgs if available,
> +     otherwise the store path to this nixpkgs. This can be used to incur a
> +     dependency on this nixpkgs.

This value is never the output path of a derivation.
