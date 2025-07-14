From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 20:56:15 +0000
Message-ID: <420575.rc2205811002@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2205811002
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -750,21 +761,36 @@ let
> [...]
> +              "passthru"
> +              "pos"
> +            ]
> +            ++ optional (__structuredAttrs || envIsExportable) "env"
> +          )
> +          // optionalAttrs __structuredAttrs { env = checkedEnv; }
> +          // optionalAttrs (preserveMetaFields != [ ]) {
> +            nixMetaJSON = builtins.toJSON (filterAttrs (n: _: (elem n preserveMetaFields)) meta);

Let's make this a pleasant format and not propagate the `pname` tech debt. It only exists because we haven't found the courage to fix the problem of these redundant three variables.
For context, the way this works is that _store path name_ == `"${pname}-${version}"` if the latter both are provided to `mkDerivation`.
`pkg.name` got the value of the store path name arguably by mistake.
The store path _name part_'s purpose is [for humans to read](https://nix.dev/manual/nix/2.30/store/store-path.html?highlight=name). It exists at the store layer and did not need to be passed back up to the Nix language layer. (More generally, I find that tacking the argument onto the returned derivation attributes is one of the biggest flaws of the language)
Instead, what Nixpkgs should do is claim the `name` name for itself, for its own purposes in packaging as opposed to a technical term from its underlying build system.

```suggestion
            nixMetaJSON = builtins.toJSON (filterAttrs (n: _: (elem n preserveMetaFields)) meta // {
              name = attrs.pname or attr.name;
              version = attrs.version or null;
            });
```

Having `null` values is good here. It shows that the omission of a value is not accidental or because of some change in the interface.

`name`, `pname` and `version` can be removed from `preserveMetaFields`.
