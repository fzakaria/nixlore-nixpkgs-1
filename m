From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] `lib`: Inherit exported builtins from the respective sub-library
Date: Sat, 22 Jun 2024 08:55:47 +0000
Message-ID: <321302.rc1649614377@nixpkgs.nixlore.dev>
In-Reply-To: <321302.patch.5d892a8ea514@nixpkgs.nixlore.dev>
References: <321302@nixpkgs.nixlore.dev> <321302.patch.5d892a8ea514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321302#discussion_r1649614377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -64,37 +64,38 @@ let
> [...]
> -    inherit (builtins) add addErrorContext attrNames concatLists
> -      deepSeq elem elemAt filter genericClosure genList getAttr
> -      hasAttr head isAttrs isBool isInt isList isPath isString length
> -      lessThan listToAttrs pathExists readFile replaceStrings seq
> -      stringLength sub substring tail trace;
> +    # TODO: For consistency, all builtins should also be available from a sub-library;
> +    # these are the only ones that are currently not
> +    inherit (builtins) addErrorContext isPath trace;

Thought: 
`addErrorContext`, `trace`, `seq`, `warnIf` share a similarity that they return identity functions in terms of the returned value, adding side effects. Perhaps these should be in a sub-library together?
- `lib.nonfunctional` - they're not just functions and they tend to be about non-functional requirements
- `lib.identities` - meh, only half of the story
- `lib.sideEffects` or `lib.effectful` - maybe? technically `derivation` or `toFile` might also qualify though, if we don't equate the creation of content addressed immutable things with the construction of Nix language values, which in practice I think we all do.


Couldn't think of a great name. Maybe it's just a fairly diverse set of functions anyway.
