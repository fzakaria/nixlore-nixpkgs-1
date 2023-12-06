From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/fetchpijul: Enable strictDeps
Date: Wed, 06 Dec 2023 17:44:40 +0000
Message-ID: <272520.patch.b9c45ec6b8f0@nixpkgs.nixlore.dev>
In-Reply-To: <272520@nixpkgs.nixlore.dev>
References: <272520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272520/commits/b9c45ec6b8f037756198e1c04588f3f4f689ce3e
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpijul/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
index dd78497d94b6..fd41cfa55355 100644
--- a/pkgs/build-support/fetchpijul/default.nix
+++ b/pkgs/build-support/fetchpijul/default.nix
@@ -18,6 +18,7 @@ else
   stdenvNoCC.mkDerivation {
     inherit name;
     nativeBuildInputs = [ pijul cacert ];
+    strictDeps = true;
 
     dontUnpack = true;
     dontConfigure = true;
