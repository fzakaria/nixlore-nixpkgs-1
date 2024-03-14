From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Thu, 14 Mar 2024 19:31:37 +0000
Message-ID: <293901.rc1525395621@nixpkgs.nixlore.dev>
In-Reply-To: <293901.patch.a7b4ee2dbef4@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.patch.a7b4ee2dbef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1525395621
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -14,29 +14,81 @@
> [...]
> -in
>  
> -rec {
> +let
> +  inherit (lib)
> +    addErrorContext
> +    assertMsg
> +    attrNames

What's the reason behind using `lib` only for some fields but `lib.<sublib>` for others? E.g. `attrNames` comes from `lib`, but `isDerivation` comes from `lib.attrsets`, even though they're available in both.
