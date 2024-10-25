From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 25 Oct 2024 14:42:03 +0000
Message-ID: <351010.rc1816814892@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1815731289@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1815731289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1816814892
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -310,12 +310,25 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
> +  in (
> +    lib.filter
> +      (
> +        f:
> +          (lib.hasSuffix ".patch" f) &&
> +          (!(lib.any (s: lib.hasSuffix s f) skipped-patches))
> +      )
> +      (lib.filesystem.listFilesRecursive mingw-patch)

No, wait, I can just explicitly list off the patches from that git derivation that I do want and then it won't be reading the derivation at eval time. Let me try it that way.
