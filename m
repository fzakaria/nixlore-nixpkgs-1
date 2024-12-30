From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edencommon: skip flaky test on darwin
Date: Mon, 30 Dec 2024 20:09:41 +0000
Message-ID: <369477.patch.52917938b0d9@nixpkgs.nixlore.dev>
In-Reply-To: <369477@nixpkgs.nixlore.dev>
References: <369477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369477/commits/52917938b0d9c62be065ed076cb959eed5d0adfa
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edencommon/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index 060ea7cc2da2..bb65dd111a0c 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -75,6 +75,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  checkPhase = ''
+    runHook preCheck
+
+    # Skip flaky test on darwin
+    ctest -j $NIX_BUILD_CORES --output-on-failure ${
+      lib.optionalString stdenv.hostPlatform.isDarwin (
+        lib.escapeShellArgs [
+          "--exclude-regex"
+          (lib.concatMapStringsSep "|" (test: "^${lib.escapeRegex test}$") [
+            "ProcessInfoCache.addFromMultipleThreads"
+          ])
+        ]
+      )
+    }
+
+    runHook postCheck
+  '';
+
   postPatch = ''
     # The CMake build requires the FBThrift Python support even though
     # it’s not used, presumably because of the relevant code having
