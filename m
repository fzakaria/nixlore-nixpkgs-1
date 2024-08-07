From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 00:45:12 +0000
Message-ID: <301350.rc1706249409@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706249409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    in
> +    ''
> +      if grep -qe ${regex} "$out"; then
> +        echo The following look like unsubstituted Nix identifiers that remain in "$out":
> +        grep -oe ${regex} "$out"
> +        echo Use the more precise '`substitute`' function if this check is in error.
> +        exit 1
> +      fi

```suggestion
      runHook preCheck
      if grep -qe ${regex} "$out"; then
        echo The following look like unsubstituted Nix identifiers that remain in "$out":
        grep -oe ${regex} "$out"
        echo Use the more precise '`substitute`' function if this check is in error.
        exit 1
      fi
      runHook postCheck
```
