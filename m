From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Thu, 19 Oct 2023 23:14:13 +0000
Message-ID: <261848.rc1366226017@nixpkgs.nixlore.dev>
In-Reply-To: <261848.patch.2099ebdf593d@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.patch.2099ebdf593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366226017
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -50,4 +50,33 @@ rec {
> [...]
> +    # The name of the variable the user entered `val` into, for inclusion in the error message
> +    name:
> +    # The list of values of what the user provided, to be compared against the values in `xs`
> +    vals:
> +    # The list of valid values
> +    xs:
> +    assertMsg
> +    (lib.all (val: lib.elem val xs) vals)

If I'm reading this right, it has a runtime of O(n^2) when we could've done O(n log n), but I guess no one are going to be doing big enough asserts for that to matter anytime soon?
