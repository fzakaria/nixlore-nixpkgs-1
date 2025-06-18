From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Wed, 18 Jun 2025 13:54:31 +0000
Message-ID: <413892.rc2154677838@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2133075695@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2133075695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2154677838
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -39,6 +39,64 @@ let
> [...]
> +          # evaluation, you can likely resume from a given point in the nested
> +          # attrset without encountering already evaluated tests again. (or
> +          # split work across multiple processes)
> +          /**
> +            An attrset structure of <testName>.<fileName> = derivation;
> +          */
> +          transposed = lib.zipAttrsWith (_k: lib.mergeAttrsList) (
> +            lib.mapAttrsToList (fileName: values: lib.mapAttrs (k: v: { "${fileName}" = v; }) values) relevant

Both are ok. I only have a preference in code that's performance critical, where eta-reduced performs better, producing fewer calls. Shorter error traces can also be nice.
