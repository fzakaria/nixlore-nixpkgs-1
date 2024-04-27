From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sat, 27 Apr 2024 15:53:04 +0000
Message-ID: <296769.rc1581850540@nixpkgs.nixlore.dev>
In-Reply-To: <296769.patch.5e36866e386c@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev> <296769.patch.5e36866e386c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#discussion_r1581850540
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
> @@ -1,46 +1,41 @@
> [...]
> -, lib
> -, stdenv
> -, fetchurl
> -, nixos
> -, testers
> -, hello
> -}:
> +{ mkPackageWithDeps, layers }: mkPackageWithDeps ({ stdenv, fetchurl, testers, lib, callPackage, nixos }: [

Consider adding `layers` as well as a function `overrideLayers` to the call here, such that they don't come from the normal fixpoint. Otherwise it's not possible to override that `layers`, which someone will inevitably need.

It also makes the separation of concerns a bit nicer:
```nix
# 1 parameter to declare that we'll be doing it the layered way
{ mkPackageWithDeps }: mkPackageWithDeps ({
  # all the rest goes here
  layers, ...
}: [
  # ...
])
```
That changes the fixpoint "state" from just overlays to `{ overlays = <composition of functions>; layers = <attrset of functions brought into scope by mkPackageWithDeps>; }`, but that seems manageable and not something users have to be aware of, as long as it works correctly. It's still just a single fixpoint, so it seems feasible to get it right.
