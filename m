From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 25 Oct 2024 14:11:54 +0000
Message-ID: <351010.rc1816764093@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1815731289@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1815731289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1816764093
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

I'm, so how do I do that? I've only ever applied patches through the patch argument to the derivation. I haven't seen any discussion of filtering them thusly. Do I need to just reference each file with a separate fetchpatch in the list? Or is there a way to do the dynamic filtering at build time?
