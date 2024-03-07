From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Thu, 07 Mar 2024 17:23:55 +0000
Message-ID: <293901.rc1516549534@nixpkgs.nixlore.dev>
In-Reply-To: <293901.patch.a7b4ee2dbef4@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.patch.a7b4ee2dbef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1516549534
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -542,4 +578,37 @@ ${expr "" v}
> [...]
> +
> +in
> +
> +# Everything in this attrset is the public interface of the file.
> +{
> +  inherit
> +    mkDconfKeyValue
> +    mkKeyValueDefault

This could be a problem if we try to render documentation from this file in the future (like with other sublibraries). I don't think nixdoc would look at documentation above `inherit` identifiers.

Not a problem for now though. Overall the pattern of being more explicit about what is being exported sounds good to me.
