From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: Init lib.mkDefinition
Date: Tue, 18 Mar 2025 16:24:02 +0000
Message-ID: <390983.rc2001457538@nixpkgs.nixlore.dev>
In-Reply-To: <390983.rc2001411578@nixpkgs.nixlore.dev>
References: <390983@nixpkgs.nixlore.dev> <390983.rc2001411578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390983#discussion_r2001457538
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-def.section.md b/nixos/doc/manual/development/option-def.section.md
> @@ -123,3 +123,47 @@ they were declared in separate modules. This can be done using
> [...]
> +Usually the file location of a definition is implicit and equal to the file it came from.
> +However, when manipulating definitions, it may be useful for them to be completely self-contained (or "free-floating").
> +
> +A free-floating definition is created with `mkDefinition { file = ...; value = ...; }`.
> +
> +Preserving the file location creates better error messages, for example when copying definitions from one option to another.
> +
> +Other properties like `mkOverride` `mkMerge` `mkAfter` can be used in the `value` attribute but not the other way around.

This is what would work
```nix
mkDefinition { 
   value = mkForce 42;
   file = "somefile.nix";
} 
```

This would not work.
```nix
mkForce (mkDefinition { 
   value = 42;
   file = "somefile.nix";
})
```

If you have any suggestions here i'd be happy to apply them.
