From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 16:39:33 +0000
Message-ID: <410912.rc2114341704@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114335407@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114335407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114341704
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +208,204 @@ let
> [...]
> +                    if builtins.match ''\[definition .*'' (last loc) != null then
> +                      sublist 0 (length loc - 1) loc
> +                    else
> +                      loc;
> +                in
> +                orig.merge loc' defs;
> +            in
> +            orig // { inherit merge; };

The point of this merge function is to pass the attrname (instead of the list entry name) in an `attrsOf (listOf (submodule))`?

I think I can come up with a more idiomatic approach if I get time.

In the worst case, you could do a similar "hack" within the submodule, instead of using a custom merge function:

```nix
submodule (
  { name, options, ... }:
  let
    name' =
      if match ''\[definition .*\]'' name == null then
      name
    else
        last (dropEnd 3 options._module.args.loc);
  in
  {
    # ...
  }
)
```
