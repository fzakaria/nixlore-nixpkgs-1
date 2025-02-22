From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release-attrpaths-superset.nix: Add attrpath to error context
Date: Sat, 22 Feb 2025 16:52:57 +0000
Message-ID: <373669.c2676302191@nixpkgs.nixlore.dev>
In-Reply-To: <373669@nixpkgs.nixlore.dev>
References: <373669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373669#issuecomment-2676302191
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember the real world case, but here's an example:

```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -99,6 +99,10 @@ with pkgs;
 
   stringsWithDeps = lib.stringsWithDeps;
 
+  Abomination = lib.recurseIntoAttrs {
+    nested = abort "ha";
+  };
+
   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
   AAAAAASomeThingsFailToEvaluate = throw ''
     Please be informed that this pseudo-package is not the only part

```

```console
$ nix-build pkgs/top-level/release-attrpaths-superset.nix  --no-show-trace
error:
       … while evaluating the attribute 'names'
         at /home/user/h/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:211:17:
          210| {
          211|   inherit paths names;
             |                 ^
          212| }

       … while calling the 'map' builtin
         at /home/user/h/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:207:11:
          206|
          207|   names = map (path: (lib.concatStringsSep "." path)) paths;
             |           ^
          208|

       … while evaluating package set attribute path 'Abomination'

       … while evaluating package set attribute path 'Abomination.nested'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: evaluation aborted with the following error message: 'ha'

```

I've chosen to show the whole path, because you may not want to read all the way back, and this is easier to understand.
(It does look a bit redundant in my example, but that's without a detailed trace)

It might be possible to enter and exit the context so that preceding contexts are forgotten, but that would probably make it a more fragile solution. What I did is put the context right where the attribute name is first read, which seems like a robust solution.
