From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 19 Jun 2025 19:05:00 +0000
Message-ID: <391544.rc2157532315@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2157532315
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -104,7 +104,7 @@ let
>      let
>        invalidDefs = filter (def: !check def.value) defs;
>      in
> -    if invalidDefs != [ ] then "Definition values: ${showDefs invalidDefs}" else null;
> +    if invalidDefs != [ ] then { message = "Definition values: ${showDefs invalidDefs}"; } else null;

This change is causing a test to [fail](https://github.com/NixOS/nixpkgs/actions/runs/15494437016/job/43627607086?pr=391544#step:6:208):

> ```
> ----------------------------------------
> ACTUAL:
> $ nix-instantiate -E 'import ./default.nix { modules = [ ./freeform-attrsOf.nix ./define-value-list.nix ];}' -A 'config.value' --eval-only --json
> error: while evaluating anonymous function at /build/lib/attrsets.nix:1529:14, called from /build/lib/attrsets.nix:1358:17:
> while evaluating anonymous function at /build/lib/types.nix:848:22, called from undefined position:
> while evaluating the attribute 'optionalValue.value' at /build/lib/modules.nix:1182:41:
> while evaluating the attribute 'headError.message' at /build/lib/types.nix:1457:23:
> value is a string while a set was expected, at /build/lib/modules.nix:1138:115
> EXPECTED: error matching 'A definition for option .* is not of type .*'
> TEST FAILED at lib/tests/modules.sh:475
> ----------------------------------------
> ```

Do we just need to update the test or is this indicating that we've changed a public API?
