From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 03 Jun 2025 22:08:19 +0000
Message-ID: <410912.rc2125014355@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2125014355
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +210,195 @@ let
> [...]
> +
> +          section = submodule (
> +            { name, options, ... }:
> +            let
> +              # if the current name is a list (starting with '[definition ') -> get
> +              # name' from _module.args.loc & use it for {type,name}Default
> +              name' =
> +                if (builtins.match ''\[definition .*'' name) == null then

If you only care about the start, you can use `lib.strings.hasPrefix` (not `lib.lists.hasPrefix` :grin: ).

```nix
lib.strings.hasPrefix "[definition " name
```

However you could also use a more precies regex instead:

```nix
builtins.match ''\[definition .*\\]'' name
```
