From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dashy-ui: The engine "node" is incompatible with this module.
Date: Mon, 06 Jan 2025 09:21:12 +0000
Message-ID: <370453.c2572654883@nixpkgs.nixlore.dev>
In-Reply-To: <370453@nixpkgs.nixlore.dev>
References: <370453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370453#issuecomment-2572654883
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm interesting case. So basically what you are saying is that the current Nix expressions don't allow to modify the nodejs version used by the `yarn*Hooks`? Let's delve into the details of that:

- `yarnConfigHook` propagates `yarn` and `fixup-yarn-lock`. The later doesn't propagate `nodejs` but essentially it provides an executable that uses `nodejs-slim`.
- `yarnBuildHook` OTH doesn't propagate anything, it only relies upon a native executable `yarn` and most likely a `node` native executable available when the hook runs.
- `yarnInstallHook` propagates `yarn`, and `nodejsInstall*` hooks that don't depend on `nodejs` at all.

I think I have a solution, but I don't have time now to quickly implement it:

Transition all derivations from `pkgs/build-support/node/fetch-yarn-deps/default.nix` to use `pkgs/by-name/`, such that it'd be easy to override them in your package like this:

```nix
nativeBuildInputs = [
  # ...
  (yarnConfigHook.override {
    fetch-yarn-lock = fetch-yarn-lock.override {
      nodejs = nodejs_20;
    };
  })
  # ...
];
```

TBH I'm not totally sure that the above won't work even with today's expressions, so perhaps check first :).

If you want to change the expressions feel free to cc me for a review.
