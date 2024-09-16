From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Mon, 16 Sep 2024 18:55:23 +0000
Message-ID: <342372.rc1761694796@nixpkgs.nixlore.dev>
In-Reply-To: <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1761694796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,34 +1,155 @@
> [...]
>  
> -    assertions = mkOption {
> -      type = types.listOf types.unspecified;
> +        # This might be replaced when tagged submodules or similar are available,
> +        # see https://github.com/NixOS/nixpkgs/pull/254790
> +        checkedAssertionItemType = let
> +          check = x: x ? assertion && x ? message;
> +        in lib.types.addCheck assertionItemType check;

There is a limitation here, where the submodule won't be accepted unless it is in the form of an attrset. Function submodules and submodules by path will not be accepted by the check, and ignored. Not sure if there is much to do about it? I don't think anyone will write either of the following anytime soon:

```nix
{
  assertions.a.b.c = { ... }: {
    assertion = true;
    message = "....";
  };
  
  assertions.x.y.z = ./myAssertion.nix;
}
```
