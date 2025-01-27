From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: improve mismatching class error mesage
Date: Mon, 27 Jan 2025 21:06:44 +0000
Message-ID: <377345.rc1931188572@nixpkgs.nixlore.dev>
In-Reply-To: <377345.patch.5c35166b7135@nixpkgs.nixlore.dev>
References: <377345@nixpkgs.nixlore.dev> <377345.patch.5c35166b7135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377345#discussion_r1931188572
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -367,7 +367,14 @@ let
> [...]
>              else
> -              throw "The module ${m._file or m.key} was imported into ${class} instead of ${m._class}."
> +              throw ''
> +                The module `${m._file or m.key}` (class: `${m._class}`) cannot be imported into a module evaluation that expects class `${class}`.
> +
> +                Help:
> +                - Ensure that you are importing the correct module.
> +                - Verify that the module's class (${m._class}) matches the expected class (${class}).

We could use more real syntax here perhaps.

```suggestion
                - Verify that the module's `_class`, ${lib.strings.escapeNixString m._class} matches the expected `class` ${lib.strings.escapeNixString class}.
```

I guess you could also do something like this on the first line, although it isn't wrong. Conceptually it is like an identifier - or at least that's how we've used it, but then I guess you could use `escapeNixIdentifier` which quotes less.
