From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.macaroonbakery: fix version string
Date: Wed, 01 Jan 2025 06:31:44 +0000
Message-ID: <369875.patch.169ee736fcb7@nixpkgs.nixlore.dev>
In-Reply-To: <369875@nixpkgs.nixlore.dev>
References: <369875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369875/commits/169ee736fcb7e5134d8dd7cc52e7a8eb0786f429
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/macaroonbakery/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/macaroonbakery/default.nix b/pkgs/development/python-modules/macaroonbakery/default.nix
index e9eb35783996..991c9bfa02a4 100644
--- a/pkgs/development/python-modules/macaroonbakery/default.nix
+++ b/pkgs/development/python-modules/macaroonbakery/default.nix
@@ -28,6 +28,12 @@ buildPythonPackage rec {
     hash = "sha256-NEhr8zkrHceeLbAyuUvc7U6dyQxkpkj0m5LlnBMafA0=";
   };
 
+  # fix version string
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "VERSION = (1, 3, 3)" "VERSION = (1, 3, 4)"
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
