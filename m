From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sat, 13 Jul 2024 22:18:46 +0000
Message-ID: <316668.rc1676961168@nixpkgs.nixlore.dev>
In-Reply-To: <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1676961168
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,62 @@ let
> [...]
> +
> +  # shortRev : (String | Integer) -> String
> +  #
> +  # Given a package revision (like "refs/tags/v12.0"), produce a short revision ("12.0").
> +  shortRev = rev:
> +    let
> +      baseRev = baseNameOf (toString rev);
> +      matchHash = builtins.match "[a-f0-9]+" baseRev;

Are git revisions case sensitive like this, and only lower case?
