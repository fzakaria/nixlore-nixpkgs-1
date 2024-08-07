From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 14:48:39 +0000
Message-ID: <332983.c2273658972@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#issuecomment-2273658972
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, in postInstall:
> 
> ```
> openmpi> substituteStream() in derivation openmpi-5.0.3: ERROR: pattern compiler=g++ doesn't match anything in file '/nix/store/4xcjjj5zghf6rb9cx2bb0k9f6m4k5wra-openmpi-5.0.3/share/openmpi/mpic++-wrapper-data.txt'
> ```

Thanks for reporting! Unfortunately, it will be hard to solve this remotely... Here's what I would have done, if I had a Darwin machine: Build `openmpi` with this temporary change applied:

```diff
diff --git i/pkgs/development/libraries/openmpi/default.nix w/pkgs/development/libraries/openmpi/default.nix
index 4af4c475ea62..93d8683fcca5 100644
--- i/pkgs/development/libraries/openmpi/default.nix
+++ w/pkgs/development/libraries/openmpi/default.nix
@@ -218,10 +218,13 @@ stdenv.mkDerivation (finalAttrs: {
         (lib.mapCartesianProduct (
           { part1, part2 }:
           ''
-            substituteInPlace "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt" \
-              --replace-fail \
-                compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 0} \
-                compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 1}
+            if [[ -f "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt" ]]; then
+              echo @@@@ "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt"
+              cat "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt"
+            else
+              echo @@@@ file does not exist \
+                "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt"
+            fi
           ''
         ))
         (lib.concatStringsSep "\n")

```

And inspect the output... We probably need to change this pattern for the Darwin... Or perhaps disable this substitution for Darwin. I wonder what comes out in those files anyway.
