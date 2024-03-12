From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: use explicit attrsets instead of an implicitly recursive attrset
Date: Tue, 12 Mar 2024 21:17:07 +0000
Message-ID: <295383.rc1522125120@nixpkgs.nixlore.dev>
In-Reply-To: <295383.rc1521943442@nixpkgs.nixlore.dev>
References: <295383@nixpkgs.nixlore.dev> <295383.rc1521943442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295383#discussion_r1522125120
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1,18 +1,36 @@
>  { lib }:
>  
>  let
> -  inherit (lib.trivial)

I think it qualifies as explicit recursion, because we're pulling from an attrset instead of a `let` binding or `rec` attrset scope.

I'd prefer to inherit from `lib` or `lib.trivial` instead of `builtins`, because inheriting from `lib` instead of `builtins` is a good practice:
 - You won't accidentally depend on a Nix evaluator version that's more recent than the minimum supported by Nixpkgs, `lib/minver.nix`.
   Whoever added the builtin to `lib` (and their reviewer) have done their due diligence.
 - In a few rare cases, the `lib` function has slightly improved behavior. The only instance that comes to mind is `foldl'`'s improved evaluation order.
