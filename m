From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Sat, 15 Feb 2025 00:21:41 +0000
Message-ID: <373287.rc1956943884@nixpkgs.nixlore.dev>
In-Reply-To: <373287.patch.6d7f6a92cc58@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev> <373287.patch.6d7f6a92cc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#discussion_r1956943884
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -566,21 +566,42 @@ rec {
> [...]
> +          payload = {inherit inStore absolute; };
> +          binOp = lhs: rhs: if lhs == rhs then lhs else null;
> +        };
> +
> +        check = x:
> +          let
> +            isInStore = builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
> +            isAbsolute = builtins.builtins.substring 0 1 (toString x) == "/";

Typo.
