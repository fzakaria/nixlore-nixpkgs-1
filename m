From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Tue, 01 Jul 2025 10:32:49 +0000
Message-ID: <299542.rc2177175842@nixpkgs.nixlore.dev>
In-Reply-To: <299542.rc2114053124@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev> <299542.rc2114053124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2177175842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/call-test.nix b/nixos/lib/testing/call-test.nix
> @@ -1,6 +1,19 @@
> [...]
>    inherit (lib) mkOption types;
> +
> +  unsafeGetAttrPosStringOr =
> +    default: name: value:
> +    let
> +      p = builtins.unsafeGetAttrPos name value;
> +    in
> +    if p == null then default else p.file + ":" + toString p.line + ":" + toString p.column;

Can follow up with a `lib` addition.
