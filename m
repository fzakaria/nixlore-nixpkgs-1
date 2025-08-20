From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Wed, 20 Aug 2025 19:35:09 +0000
Message-ID: <391544.rc2289112534@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133792163@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133792163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2289112534
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,32 @@ let
> [...]
> +              defs = defsFinal;
> +            }
> +          else
> +            {
> +              headError = null;
> +              value = mergedValue;
> +              valueMeta = { };
> +            }

@roberth @infinisil  I tested both approaches now:

1. Adding `type` via `modules.nix` 

Requires using another let binding and one update operator in the hot path (merging).
The second one should be lazy i think
```nix
        (
          let
            r =
                type.merge.v2 {
                  inherit loc;
                  defs = defsFinal;
                };
          in
          r
          // {
            valueMeta = r.valueMeta // {
              inherit type;
            };
          }
        );
```

Did nixos eval, 20 runs with hyperfine, 1 warmup

CPU Time increased, but i also got another run, where noise was bigger than the change.

| Key | Before (μ ± SEM) | After (μ ± SEM) | Δ Abs | Δ % |
|-----|------------------|-----------------|--------|------|
| cpuTime | 2.2103133428664434 ± 0.015082956966886411 | 2.2564680462791804 ± 0.01613245960140519 | 0.046155 | 2.09% |
| nrOpUpdates | 306096 ± 0.0 | 311462 ± 0.0 | 5366.000000 | 1.75% |

... other stats omited

This means we need to update every `checkedAndMerged` which holds `value` which explains the stats. 

2. adding `valueMeta.type` in types, instead of updating afterwards.
Most notably (nixos eval)
0% change, since updating valueMeta is not needed to access the value.
Obvious drawback. Every type is responsible to properly set it, which may make traversal later on brittle, especially on custom / downstream types. 

I am not sure if we should add another update operation into the hot path?
On the other hand if we really want to support `attrsWith { getElemType ... } ` like in the commit you showed i cannot think of a different reasonable way. 

We could add checking for valueMeta, so every type that defines valueMeta also needs to set `type`. This would defer the problem into the time when somebody tries to access malformed valueMeta, which is probably also kind of bad.
We cannot really control peoples custom types because we wanted `valueMeta` to be freeform. It would be a pitty if custom types siltently don't work with this, because we have to many unbespoke conventions.

For making this tradeof more future extensible i wouldn't add `type` directly to valueMeta but maybe reserve `_internal = { inherit type; }` or similar that we can extend in the future without creating collisions in valueMeta
