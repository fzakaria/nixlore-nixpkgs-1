From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Sun, 06 Jul 2025 11:30:29 +0000
Message-ID: <419533.rc2188198634@nixpkgs.nixlore.dev>
In-Reply-To: <419533.patch.0e85afdad01e@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev> <419533.patch.0e85afdad01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533#discussion_r2188198634
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -35,32 +64,104 @@ buildNpmPackage rec {
> [...]
> +  '';
> +
> +  preFixup =
> +    let
> +      variablesMapped =
> +        isServer:
> +        (lib.concatMapStrings (attr: "--set ${attr.name} ${attr.value} ") (
> +          lib.attrsToList (

is `lib.concatMapAttrsStringSep` possible here?
