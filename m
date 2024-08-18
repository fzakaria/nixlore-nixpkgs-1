From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 00:20:58 +0000
Message-ID: <335110.rc1720863555@nixpkgs.nixlore.dev>
In-Reply-To: <335110.patch.e4d9ff2d1163@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev> <335110.patch.e4d9ff2d1163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#discussion_r1720863555
X-GitHub-Login: philiptaron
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

I agree with @wolfgangwalther that this ought to be an error, but the set of packages it touches is pretty high. We'll patch it all up in the next staging-next.
