From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Wed, 22 May 2024 01:53:20 +0000
Message-ID: <313144.rc1609159941@nixpkgs.nixlore.dev>
In-Reply-To: <313144.patch.7c1185b3a423@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.patch.7c1185b3a423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r1609159941
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1338,4 +1336,15 @@ rec {
> [...]
> +      ''
> +        lib.strings.${name} only supports lists; use lib.lists.${name} instead.
> +        The lib.strings.${name} alias is deprecated and will be removed after the NixOS 2024.11 release.
> +      '';
> +  in {
> +    # warnings added 2024-05-21
> +    head = x: lib.warn (head_tail_warn_msg "head") (builtins.head x);
> +    tail = x: lib.warn (head_tail_warn_msg "tail") (builtins.tail x);

```suggestion
    head = lib.warn (head_tail_warn_msg "head") builtins.head;
    tail = lib.warn (head_tail_warn_msg "tail") builtins.tail;
```

This way the error gets thrown only once (generally how deprecations are done in `lib`)
