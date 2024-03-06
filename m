From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 06 Mar 2024 20:53:48 +0000
Message-ID: <284551.c1981762334@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1981762334
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it could be this instead:
> 
> ```nix
> {
>   type = "foo";
>   foo = {
>     # ...
>   };
> }
> ```

To implement this, existing constructs and laziness may be enough, if you're not doing RFC 42 settings (`config` would have noise and/or be partial).

Example:

```nix
{ config, options, ... }: {
  options.widget = {
    type = mkOption { type = enum [ "foo" "bar" ]; };
    # Ignore when `type != "foo"`
    foo = mkOption { type = submodule fooModule; };
    # Or you could force it. Strictness can make infinite recursions happen, but seems unlikely.
    bar = mkOption {
      type = submodule barModule;
      apply = throwIf
        (options.widget.type.value != "bar")
        "${options.widget.bar} is not defined because ${options.widget.type} is ${lib.strings.escapeNixString options.widget.type.value} instead of \"bar\". ";
    };
  };
}
```

It is somewhat more extensible. If it turns out that the option has sub-options that are valid for all tags, you can just add them directly under `widget`.

Yet another possible syntax is `{ type = ...; value = ...; }`, which is also close to `attrTag`, through the isomorphism that uses `lib.nameValuePair`.

So we have these possible syntaxes. I've taken the liberty to name them (but better suggestions welcome).

- `attrTag`: `{ ${tag} = v; }`
- `typeTag`: `{ type = tag; value = v; }`
- `explicitTag`: `{ type = tag; ${tag} = v; }`
- `taggedSubmodule` `v // { type = tag; }` roughly
