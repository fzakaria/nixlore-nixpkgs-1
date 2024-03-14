From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Thu, 14 Mar 2024 19:45:56 +0000
Message-ID: <293901.rc1525410405@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1525395621@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1525395621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1525410405
X-GitHub-Login: philiptaron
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

This was the first PR I made against `lib`, so the _historical_ reason is that I was trying to do the work by hand and I didn't have the script I later wrote to gather and use the names automatically.

If you have a preference, I'd be glad to accommodate.
