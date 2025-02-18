From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiconthemes: move qtsvg into propagatedBuildInputs
Date: Tue, 18 Feb 2025 23:33:59 +0000
Message-ID: <383197.patch.ad5791c0fb2b@nixpkgs.nixlore.dev>
In-Reply-To: <383197@nixpkgs.nixlore.dev>
References: <383197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383197/commits/ad5791c0fb2b5076c8569a3e311249294d12176b
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kiconthemes/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/kiconthemes/default.nix b/pkgs/kde/frameworks/kiconthemes/default.nix
index de93cd9d8360..6797f177efd1 100644
--- a/pkgs/kde/frameworks/kiconthemes/default.nix
+++ b/pkgs/kde/frameworks/kiconthemes/default.nix
@@ -9,8 +9,11 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtdeclarative
-    qtsvg
     qttools
   ];
+  extraPropagatedBuildInputs = [
+    qtsvg
+  ];
+
   meta.mainProgram = "kiconfinder6";
 }
