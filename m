From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Fri, 06 Jun 2025 23:37:39 +0000
Message-ID: <413892.rc2133075695@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2133075695
X-GitHub-Login: MattSturgeon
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

Again, was this intentional?

```suggestion
            lib.mapAttrsToList (fileName: lib.mapAttrs (k: v: { "${fileName}" = v; })) relevant
```

Not really important, I'm just curious if you have a preference for either code style.
