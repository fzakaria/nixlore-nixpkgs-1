From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: backport Darwin sandbox locale fix
Date: Sat, 04 Jan 2025 13:13:45 +0000
Message-ID: <370849.patch.a5db6153d76e@nixpkgs.nixlore.dev>
In-Reply-To: <370849@nixpkgs.nixlore.dev>
References: <370849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370849/commits/a5db6153d76e2e0074e52d7926d9e547538295d6
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Reno Dakota <paparodeo@proton.me>
---
 pkgs/by-name/sa/sage/sage-tests.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-tests.nix b/pkgs/by-name/sa/sage/sage-tests.nix
index 6080d8204fc1..b7e67864b75f 100644
--- a/pkgs/by-name/sa/sage/sage-tests.nix
+++ b/pkgs/by-name/sa/sage/sage-tests.nix
@@ -49,6 +49,12 @@ stdenv.mkDerivation {
     makeWrapper "${sage-with-env}/bin/sage" "$out/bin/sage"
   '';
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # prevent warnings about assigning LC_* to "C" resulting in broken tests
+    # when run in darwin sandbox
+    LC_ALL = "en_US.UTF-8";
+  };
+
   doInstallCheck = true;
   installCheckPhase = ''
     export HOME="$TMPDIR/sage-home"
