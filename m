From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Sat, 20 Jul 2024 13:47:05 +0000
Message-ID: <313420.c2241157092@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#issuecomment-2241157092
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK I fail to understand the benefit here. If you can put random derivations into `extraExtensions`, it doesn't seem to make a difference compared to `withExtensions (const [ hello ])`.
> 
> What am I missing?

The `withExtension` attribute may be represented as follows:
```
withExtensions :: ({} -> []) -> []
```

Its first and only argument, the function, takes an attribute set and returns a list. As of now, there's no way for the user to change that attribute set:

```nix
let
  passExtensions = import ./extensions { inherit pkgs; };

  env = extensions:
    let
      selected = [ pass ] ++ extensions passExtensions
        ++ lib.optional tombPluginSupport passExtensions.tomb;

```

Thus, the user may not add extensions not yet packaged on nixpkgs in a simple manner to its pass derivation.

With this PR, the user will be able to pass new extensions or shadow existing ones with the `extraExtensions` argument:

```diff
-  passExtensions = import ./extensions { inherit pkgs; };
+  passExtensions = import ./extensions { inherit pkgs; } // extraExtensions;
```
