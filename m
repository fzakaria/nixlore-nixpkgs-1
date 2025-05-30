From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/74] tl-expected: adopt
Date: Fri, 30 May 2025 06:59:31 +0000
Message-ID: <412266.patch.3cdeb00be886@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/3cdeb00be886c92a8211f48ac6b924b79a3f3c27
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tl-expected/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tl-expected/package.nix b/pkgs/by-name/tl/tl-expected/package.nix
index 040fab0ef9da..08fbe63a05f0 100644
--- a/pkgs/by-name/tl/tl-expected/package.nix
+++ b/pkgs/by-name/tl/tl-expected/package.nix
@@ -3,26 +3,33 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tl-expected";
-  version = "1.1.0";
+  version = "1.3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
 
   src = fetchFromGitHub {
     owner = "TartanLlama";
     repo = "expected";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AuRU8VI5l7Th9fJ5jIc/6mPm0Vqbbt6rY8QCCNDOU50=";
+    hash = "sha256-+9M1++ZYaZNJGjEoI6+J8565R2wlznoDWW8MPrmCMoU=";
   };
 
   nativeBuildInputs = [ cmake ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "C++11/14/17 std::expected with functional-style extensions";
     homepage = "https://tl.tartanllama.xyz/en/latest/api/expected.html";
     license = lib.licenses.cc0;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
   };
 })
