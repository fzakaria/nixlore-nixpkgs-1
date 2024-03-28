From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagsWrapped: rewrite to use callPackage injection and be a derivation
Date: Thu, 28 Mar 2024 02:01:02 +0000
Message-ID: <299245.rc1542222910@nixpkgs.nixlore.dev>
In-Reply-To: <299245.r1965041633@nixpkgs.nixlore.dev>
References: <299245@nixpkgs.nixlore.dev> <299245.r1965041633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299245#discussion_r1542222910
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -14,9 +14,19 @@
> [...]
> -in
>  
> -with lib;
> +  inherit (lib)
> +    getDev
> +    getLib
> +    licenses
> +    maintainers

Side note: I'm on the fence about this. `licenses` and `maintainers` are used only locally, typically in one place per file, and I wouldn't mind to have them `with`'ed there. Having a `let ... in` per `meta` seems a bit much, but may not be wrong. I think this change okay-ish, and people can always clean it up if they touch the code and feel hindered by doing it that way.
