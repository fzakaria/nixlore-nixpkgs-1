From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Fri, 08 Mar 2024 16:42:51 +0000
Message-ID: <293901.rc1517973426@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1516549534@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1516549534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1517973426
X-GitHub-Login: philiptaron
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

Turns out that `nixdoc` sees through these lines without an issue. Opened https://github.com/nix-community/nixdoc/pull/111 to rework a test to show that's the case.
