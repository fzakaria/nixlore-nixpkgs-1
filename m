From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sun, 02 Jun 2024 20:41:36 +0000
Message-ID: <316668.rc1623649599@nixpkgs.nixlore.dev>
In-Reply-To: <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1623649599
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,64 @@ let
> [...]
> +
> +  # shortRev : (String | Integer) -> String
> +  #
> +  # Given a package revision (like "refs/tags/v12.0"), produce a short revision ("12.0").
> +  shortRev = rev_:
> +    let
> +      rev = toString rev_;
> +      baseRev = baseNameOf rev;

No reason to do this other way:
```suggestion
      baseRev = baseNameOf (toString rev);
```
