From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Wed, 11 Jun 2025 08:18:56 +0000
Message-ID: <415666.c2961683736@nixpkgs.nixlore.dev>
In-Reply-To: <415666@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#issuecomment-2961683736
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that this change broke the `nixos-rebuild` for me. An example `nixpkgs` test is `nixosTests.man`:

```
$ nix build --no-link -f. nixosTests.man -L
...
lazy-options.json>            42| in
lazy-options.json>            43| lib.optionalAttrs pkgs.config.allowAliases aliases
lazy-options.json>              |                   ^
lazy-options.json>            44| // rec {
lazy-options.json>
lazy-options.json>        error: expected a set but found null: null
lazy-options.json> Cacheable portion of option doc build failed.
```

https://github.com/NixOS/nixpkgs/pull/415719 proposed by Philip does fix the failure for me when applied to `master`.
