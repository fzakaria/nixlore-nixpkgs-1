From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] root: add nixpkgs-review to shell.nix
Date: Sat, 13 Jul 2024 14:06:19 +0000
Message-ID: <326832.patch.f696c9602804@nixpkgs.nixlore.dev>
In-Reply-To: <326832@nixpkgs.nixlore.dev>
References: <326832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326832/commits/f696c9602804fee34684cdbdd43a97d81f13c38b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is endorsed in CONTRIBUTING.md, as well as in the default
PR description template. It would be very useful to include this utility
in our shell.nix.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 shell.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/shell.nix b/shell.nix
index b6480290b650..db447040db9d 100644
--- a/shell.nix
+++ b/shell.nix
@@ -22,9 +22,12 @@ let
   };
 in
 pkgs.mkShellNoCC {
-  packages = [
+  packages = with pkgs; [
     # The default formatter for Nix code
-    # https://github.com/NixOS/nixfmt
-    pkgs.nixfmt-rfc-style
+    # See https://github.com/NixOS/nixfmt
+    nixfmt-rfc-style
+    # Helper to review Nixpkgs PRs
+    # See CONTRIBUTING.md
+    nixpkgs-review
   ];
 }
