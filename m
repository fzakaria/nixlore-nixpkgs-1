From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 00:34:19 +0000
Message-ID: <335110.rc1720864827@nixpkgs.nixlore.dev>
In-Reply-To: <335110.rc1720863555@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev> <335110.rc1720863555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#discussion_r1720864827
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -439,6 +450,18 @@ let
> [...]
> +      let
> +        quote = s: ''"${s}"'';
> +        variables = unstructuredArrays attrs;
> +        variablesStr = builtins.concatStringsSep ", " (map quote variables);
> +        usePlural = variables != [(builtins.head variables)];
> +        plural = optionalString usePlural "s";
> +      in
> +      { valid = "warn";

We need to consider out‐of‐tree users too. I agree with the suggestion to add the “this will break” warning and then make it a hard error on the next release.
