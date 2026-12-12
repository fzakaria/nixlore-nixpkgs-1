From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] kafka-cmak: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:02:15 +0000
Message-ID: <601295.patch.06691922ea5a@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295/commits/06691922ea5aa27702737eb2e21ad6ce55358b2e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafka-cmak/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ka/kafka-cmak/package.nix b/pkgs/by-name/ka/kafka-cmak/package.nix
index 45433c183098..00928f239beb 100644
--- a/pkgs/by-name/ka/kafka-cmak/package.nix
+++ b/pkgs/by-name/ka/kafka-cmak/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  bashNonInteractive,
   jdk,
   gawk,
   makeBinaryWrapper,
@@ -16,7 +17,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-jMF1v2WV8ataFkz2VuVXOE6/QV+Kb0KBVRfj8yKdkUQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of cmak and the log-config scripts
     gawk
     jdk
   ];
