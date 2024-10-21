From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] [wip] new types
Date: Mon, 21 Oct 2024 06:59:03 +0000
Message-ID: <350161.patch.5b33e28a4c9e@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/5b33e28a4c9e9291022eae7d1a040657f459f1e2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 6c4a66c4e3c0..0cfe7bf0cb95 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -510,6 +510,27 @@ rec {
           else res;
     };
 
+    driverPackage = package // rec {
+      check = (x:
+        isDerivation x
+        # Must have an APIs attribute
+        && x.passthru.APIs or [ ] != [ ]
+        # If it has a lower bitness package, check it aswell
+        && (
+          if x.stdenv.is64bit && x.passthru ? lowerBitnessPackage
+          then check x.passthru.lowerBitnessPackage
+          else true
+        )
+      );
+    };
+
+    packageSelector = mkOptionType {
+      name = "packageSelector";
+      descriptionClass = "noun";
+      check = x: isFunction x; # TODO check whether the package selects a drv
+      merge = mergeEqualOption;
+    };
+
     shellPackage = package // {
       check = x: isDerivation x && hasAttr "shellPath" x;
     };
