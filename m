From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kivy: fix build
Date: Mon, 24 Mar 2025 09:48:35 +0000
Message-ID: <392670.patch.5f322ab4f55e@nixpkgs.nixlore.dev>
In-Reply-To: <392670@nixpkgs.nixlore.dev>
References: <392670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392670/commits/5f322ab4f55e26f4202128184abb5b64166d7ebc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 40d161bd5970..83904935fb45 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -90,7 +90,8 @@ buildPythonPackage rec {
     ''
       substituteInPlace pyproject.toml \
         --replace-fail "setuptools~=69.2.0" "setuptools" \
-        --replace-fail "wheel~=0.44.0" "wheel"
+        --replace-fail "wheel~=0.44.0" "wheel" \
+        --replace-fail "cython>=0.29.1,<=3.0.11" "cython"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       substituteInPlace kivy/lib/mtdev.py \
