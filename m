From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 30 May 2025 11:45:21 +0000
Message-ID: <391544.c2922170821@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-2922170821
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I added @infinisil's suggestion and tried headError for the `either` type you where concerned about:

Some points that i think need to be done (maybe not all within this PR)

- [ ] Figure out what we want to do with `addCheck`  #https://github.com/NixOS/nixpkgs/issues/396021 
      -> At least maintain the same kind of `brokennes`, without futher breaking it.
      -> Alternatives, that would integrate well with this change? It seems people like to override the `check` in isolation sometimes.
- [ ] Properly document the new interface
  - [ ] Decide on status: *encouraged*, *internal* ?
- [ ] `type.{either, coercedTo}` we should migrate them in this PR ? i would test how they integrate with the proposed changes.
- [ ] should `headError` live under `valueMeta`, that would make it reachable via options.valueMeta as well. Would be very neat because we might display some module system errors before they actually throw. (at least for the types that use the new interface) 
  Example
   ```nix-repl
   nix-repl> eval.options.either_v1.valueMeta
   { headError = "The option `either_v1` is neither a value of type `string` nor `boolean`, Definition values: \n- In `foo.nix': 1"; }
   ```
   This is incredible helpful for automating error reports.
   
   
   Pros: 
   - Less top-level attributes, narrows down the interface
   - Makes semantically sense in valueMeta since it is 'about' the value
  
  Cons: 
   - Nested structure, maybe also need handling in case a type has missing headError or valueMeta
   - Less sanity checkable, while we could add a check like i did see `ensureMergedValueEnvelope`
