From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apbs: add libutil for darwin
Date: Thu, 31 Oct 2024 01:48:13 +0000
Message-ID: <352515.patch.8fa1386a9869@nixpkgs.nixlore.dev>
In-Reply-To: <352515@nixpkgs.nixlore.dev>
References: <352515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352515/commits/8fa1386a9869a03da4ecd9ffc00b629c910a086e
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/apbs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/chemistry/apbs/default.nix b/pkgs/applications/science/chemistry/apbs/default.nix
index 766e4dcbd557..87cd5fed1373 100644
--- a/pkgs/applications/science/chemistry/apbs/default.nix
+++ b/pkgs/applications/science/chemistry/apbs/default.nix
@@ -8,6 +8,7 @@
 , python3
 , libintl
 , libiconv
+, darwin
 }:
 let
   # this is a fork version of fetk (http://www.fetk.org/)
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libintl
     libiconv
+    darwin.libutil
   ];
 
   cmakeFlags = [
