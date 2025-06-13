From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.debug.throwTestFailures`: init
Date: Fri, 13 Jun 2025 19:34:42 +0000
Message-ID: <416207.rc2145942389@nixpkgs.nixlore.dev>
In-Reply-To: <416207.patch.dc4cf169932b@nixpkgs.nixlore.dev>
References: <416207@nixpkgs.nixlore.dev> <416207.patch.dc4cf169932b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416207#discussion_r2145942389
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -454,6 +456,114 @@ rec {
> [...]
> +      description ? "tests",
> +      ...
> +    }:
> +    if failures == [ ] then
> +      null
> +    else
> +      let
> +        toPretty = generators.toPretty { allowPrettyValues = true; };

I have something lying around in my configurations repo that is surprisingly similar ;)

For the `toPretty` I do have `unsafeDiscardStringContext . indent . generators.toPretty {}` though.

The `unsafeDiscardStringContext` is useful when the `toPretty` stumbles upon a derivation that would be realized without it (I ran into the problem when writing a test for a flake helper where I creating a bunch of "mock" derivations for different systems and Nix then tried to build those when the error-string got forced).

The `indent` essentially adds a bit of padding on each line which made the output IMHO a little nicer when viewing the diff of multi-line structures.

(Not a request for a change, just two recommendations that I found useful when I started using the tester thingy).
