From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 17:13:19 +0000
Message-ID: <355271.rc1838486942@nixpkgs.nixlore.dev>
In-Reply-To: <355271.rc1838464527@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.rc1838464527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1838486942
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
> [...]
> +  */
> +  wrapWithWarn =
> +    msg: pkg:
> +    pkg
> +    // {
> +      drvPath = lib.warn msg pkg.drvPath;
> +    }
> +    // builtins.listToAttrs (

`pkg.outputs` is the correct source of truth here.

`all` only has the values, and you can't get the output attribute name from those, or at least not without questionable code with many assumptions.
