From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: 2.1.4 -> 2.2.0
Date: Tue, 20 Aug 2024 13:54:00 +0000
Message-ID: <336062.patch.244e208f4da0@nixpkgs.nixlore.dev>
In-Reply-To: <336062@nixpkgs.nixlore.dev>
References: <336062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336062/commits/244e208f4da038455a0121bda323478dd6182461
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/miniflux/v2/releases/tag/2.2.0

diff: https://github.com/miniflux/v2/compare/2.1.4...2.2.0
(cherry picked from commit 4c059d484ed368b9aa232753d68d3faf45883fa7)
---
 pkgs/servers/miniflux/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index f29e46c2a455..9e0e854435c8 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -2,25 +2,16 @@
 
 buildGoModule rec {
   pname = "miniflux";
-  version = "2.1.4";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "v2";
     rev = "refs/tags/${version}";
-    hash = "sha256-1EH8KtKdAssxLk0IyhJsbrFU1obDTvmaGtFyLVlnOdQ=";
+    hash = "sha256-JE0sHxmvLGvbgOqH5f7OONAvP93dJLWLAbgTnlNHGHE=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # Fix panic during YouTube channel feed discovery
-      name = "miniflux-pr2742.patch";
-      url = "https://github.com/miniflux/v2/commit/79ea9e28b5a8c09f4d1dcbf31b661fb5f8e85e6a.patch";
-      hash = "sha256-BZPv83QsJ6iJs12FLALfTN//VZL/BfGkXs3Pzn9cGeU=";
-    })
-  ];
-
-  vendorHash = "sha256-kr2qCKuwp6Fpr0zEjggqk4Mff3V9pxGLU71lRhdRrW8=";
+  vendorHash = "sha256-Y5FcKmvYMN9Q9/VpP8IWclFXt7gl61UiyPJ+Rdmlito=";
 
   nativeBuildInputs = [ installShellFiles ];
 
