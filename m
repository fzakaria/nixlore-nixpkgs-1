From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 28 Feb 2025 11:54:48 +0000
Message-ID: <385143.rc1975286916@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1973368015@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1973368015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1975286916
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -882,6 +882,13 @@ rec {
> [...]
>  
> +    overlayType = lib.mkOptionType {
> +      name = "nixpkgs-overlay";
> +      description = "nixpkgs overlay";
> +      check = lib.isFunction;
> +      merge = lib.mergeOneOption;
> +    };
> +

`mkOverride` replaces the entire value, so the type doesn't need to merge anything. I really meant `mkOrder`, which creates an explicit ordering. Found the issue
- https://github.com/NixOS/nixpkgs/issues/215486

```suggestion
    extensionFunction = lib.mkOptionType {
      name = "extensionFunction";
      description = "extension function";
      check = lib.isFunction;
      # A more capable function is possible, see
      # https://github.com/NixOS/nixpkgs/issues/215486
      merge = lib.mergeOneOption;
    };

```
