From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Tue, 18 Jun 2024 23:02:32 +0000
Message-ID: <313005.c2177224987@nixpkgs.nixlore.dev>
In-Reply-To: <313005@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#issuecomment-2177224987
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently nixpkgs-review and ofborg didn’t run passthru.tests and nixosTests 🧐

@tie Yeah, that's annoying.  You might want to track this: https://github.com/Mic92/nixpkgs-review/issues/77

In the meantime I've been running this from the nixpkgs-review shell:

```
nix-build --expr 'map (a: if a?tests then a.tests else []) ((import ./attrs.nix) (import ./nixpkgs {}))'
```

It runs the tests from changed packages, but not all changed tests.
