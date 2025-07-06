From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conky: 1.22.1 -> 1.22.2
Date: Sun, 06 Jul 2025 12:34:04 +0000
Message-ID: <422930.patch.81ff0b61e606@nixpkgs.nixlore.dev>
In-Reply-To: <422930@nixpkgs.nixlore.dev>
References: <422930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422930/commits/81ff0b61e606db91b55589747ac8365a5c650c7c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conky/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index fa62fde1900e..1ef67406f0e8 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -89,24 +89,15 @@ assert extrasSupport -> python3 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conky";
-  version = "1.22.1";
+  version = "1.22.2";
 
   src = fetchFromGitHub {
     owner = "brndnmtthws";
     repo = "conky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tEJQWZBaiX/bONPZEuGcvbGidktcvxUZtLvcGjz71Lk=";
+    hash = "sha256-tMnfdW1sbZkt8v6DITM2R0ZwyN+xs7VLGZDityYt38Q=";
   };
 
-  patches = [
-    # Upstream patch to install extra syntax files, remove after next release
-    (fetchpatch {
-      name = "install-extra-syntax-files";
-      url = "https://github.com/brndnmtthws/conky/commit/c67d8c27d1d091968a98ee49b313935eb7ea67fd.patch";
-      hash = "sha256-NaQlQm+7iJWtdKYErTak5CPLNUBlsWb7sECNg0i3fWY=";
-    })
-  ];
-
   # pkg-config doesn't detect wayland-scanner in cross-compilation for some reason
   postPatch = ''
     substituteInPlace cmake/ConkyPlatformChecks.cmake \
