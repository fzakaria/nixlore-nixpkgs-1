From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: remove stdenv fully
Date: Thu, 20 Mar 2025 04:03:41 +0000
Message-ID: <391178.c2739072107@nixpkgs.nixlore.dev>
In-Reply-To: <391178@nixpkgs.nixlore.dev>
References: <391178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391178#issuecomment-2739072107
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full trace. It really looks like the stdenv is being pulled into the scope, but only for spliced package sets.

<pre>
error:
       … from call site
         at /home/audrey/proj/nix/nixpkgs/pkgs/top-level/qt6-packages.nix:33:17:
           32|   # LIBRARIES
           33|   accounts-qt = callPackage ../development/libraries/accounts-qt { };
             |                 ^
           34|   appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };

       … while calling 'callPackageWith'
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:240:19:
          239|   callPackageWith =
          240|     autoArgs: fn: args:
             |                   ^
          241|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /home/audrey/proj/nix/nixpkgs/lib/trivial.nix:1000:7:
          999|     { # TODO: Should we add call-time "type" checking like built in?
         1000|       __functor = self: f;
             |       ^
         1001|       __functionArgs = args;

       … while calling anonymous lambda
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       … while calling the 'isAttrs' builtin
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:173:10:
          172|       in
          173|       if isAttrs result then
             |          ^
          174|         result

       … from call site
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       … while calling anonymous lambda
         at /home/audrey/proj/nix/nixpkgs/pkgs/development/libraries/accounts-qt/default.nix:1:1:
            1| {
             | ^
            2|   stdenv,

       … while evaluating a branch condition
         at /home/audrey/proj/nix/nixpkgs/pkgs/top-level/splice.nix:73:11:
           72|             # on to splice them together.
           73|           if lib.isDerivation defaultValue then augmentedValue // spliceReal {
             |           ^
           74|             pkgsBuildBuild = tryGetOutputs valueBuildBuild;

       … from call site
         at /home/audrey/proj/nix/nixpkgs/pkgs/top-level/splice.nix:73:14:
           72|             # on to splice them together.
           73|           if lib.isDerivation defaultValue then augmentedValue // spliceReal {
             |              ^
           74|             pkgsBuildBuild = tryGetOutputs valueBuildBuild;

       … while calling 'isDerivation'
         at /home/audrey/proj/nix/nixpkgs/lib/attrsets.nix:1282:5:
         1281|   isDerivation =
         1282|     value: value.type or null == "derivation";
             |     ^
         1283|

       … while evaluating the attribute 'stdenv'
         at /home/audrey/proj/nix/nixpkgs/pkgs/top-level/qt6-packages.nix:139:3:
          138|   # when removing, don't forget to remove a workaround in `pkgs/kde/default.nix`
          139|   stdenv = throw "Accessing the invalid property";
             |   ^
          140| }

       … while calling the 'throw' builtin
         at /home/audrey/proj/nix/nixpkgs/pkgs/top-level/qt6-packages.nix:139:12:
          138|   # when removing, don't forget to remove a workaround in `pkgs/kde/default.nix`
          139|   stdenv = throw "Accessing the invalid property";
             |            ^
          140| }

       error: Accessing the invalid property
</pre>
