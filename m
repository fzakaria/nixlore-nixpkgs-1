From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 16:19:46 +0000
Message-ID: <385143.rc2106245486@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.463f7689c660@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.463f7689c660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106245486
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1082,6 +1082,15 @@ let
> [...]
> +        name = "extensionFunction";
> +        description = "extension function";
> +        check = lib.isFunction;
> +        # A more capable function is possible, see
> +        # https://github.com/NixOS/nixpkgs/issues/215486
> +        merge = lib.mergeOneOption;
> +      };
> +

Factoring this out should be its own commit. This is one of the reasons the commit history needs to be cleaned up and not just squashed.
