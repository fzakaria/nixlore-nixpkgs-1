From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Make it more intuitive to disable mlimgloader
Date: Wed, 05 Jun 2024 08:57:25 +0000
Message-ID: <316949.c2149257683@nixpkgs.nixlore.dev>
In-Reply-To: <316949@nixpkgs.nixlore.dev>
References: <316949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316949#issuecomment-2149257683
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if I'm understanding this correctly, mlimgloader implies image and the other way around too?

Hmm it's not that the `buildPhase` or `configurePhase` will fail if these options are opposites. Here are results from a few build attempts:

```sh
nix build \
  --print-build-logs --keep-going \
  --no-link --print-out-paths \
  --impure --expr 'with (builtins.getFlake "'$PWD'").legacyPackages.${builtins.currentSystem}; [
    (mlterm.override {
      enableFeatures = mlterm.enableFeatures // {
        image = true;
      };
      enableTools = mlterm.enableTools // {
        mlimgloader = true;
      };
    })
    (mlterm.override {
      enableFeatures = mlterm.enableFeatures // {
        image = false;
      };
      enableTools = mlterm.enableTools // {
        mlimgloader = true;
      };
    })
    (mlterm.override {
      enableFeatures = mlterm.enableFeatures // {
        image = true;
      };
      enableTools = mlterm.enableTools // {
        mlimgloader = false;
      };
    })
    (mlterm.override {
      enableFeatures = mlterm.enableFeatures // {
        image = false;
      };
      enableTools = mlterm.enableTools // {
        mlimgloader = false;
      };
    })
  ]'
```

Apparently all of the above derivations produced an `mlimgloader` binary... Meaning that the original comment was correct. I probably misunderstood upstream in https://github.com/arakiken/mlterm/issues/69 - the discussion there was messy.

I think I will pass on this PR, as upstream isn't coherent regarding this behavior. Sorry for taking your time @Atemu , and thanks for your help anyway.
