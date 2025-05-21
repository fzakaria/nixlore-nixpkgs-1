From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cynthion: remove amaranth version override
Date: Wed, 21 May 2025 06:55:47 +0000
Message-ID: <409309.patch.c1d715fce65a@nixpkgs.nixlore.dev>
In-Reply-To: <409309@nixpkgs.nixlore.dev>
References: <409309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409309/commits/c1d715fce65a032123e885024516498277aab2ca
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cynthion/package.nix | 23 +----------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/by-name/cy/cynthion/package.nix b/pkgs/by-name/cy/cynthion/package.nix
index 70c767cf8ef7..59c1005d8628 100644
--- a/pkgs/by-name/cy/cynthion/package.nix
+++ b/pkgs/by-name/cy/cynthion/package.nix
@@ -1,26 +1,5 @@
 {
   python3,
-  fetchFromGitHub,
 }:
 
-let
-  python = python3.override {
-    self = python3;
-    packageOverrides = _: super: {
-      amaranth = super.amaranth.overridePythonAttrs rec {
-        version = "0.4.1";
-
-        src = fetchFromGitHub {
-          owner = "amaranth-lang";
-          repo = "amaranth";
-          rev = "refs/tags/v${version}";
-          sha256 = "sha256-VMgycvxkphdpWIib7aZwh588En145RgYlG2Zfi6nnDo=";
-        };
-
-        postPatch = null;
-      };
-    };
-  };
-in
-
-python.pkgs.toPythonApplication python.pkgs.cynthion
+python3.pkgs.toPythonApplication python3.pkgs.cynthion
