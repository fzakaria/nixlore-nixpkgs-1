From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Tue, 09 Jan 2024 12:43:40 +0000
Message-ID: <278522.rc1446047811@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1445084697@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1445084697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1446047811
X-GitHub-Login: lf-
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

Oh, you're right, I didn't realize Nix doesn't store derivers for builtin fetchers, I thought it did for some reason.
