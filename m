From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] persepolis: apply Darwin patches on Linux as well
Date: Sat, 02 Mar 2024 17:49:05 +0000
Message-ID: <292837.patch.5047bcf30a3b@nixpkgs.nixlore.dev>
In-Reply-To: <292837@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837/commits/5047bcf30a3b8e592c0656fb7093661e7cea55dc
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will aid maintainability, as maintainers changing the package on
Linux will immediately see if the patches break without having to wait
for ofborg to tell them.
---
 pkgs/tools/networking/persepolis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
index d3b1441a4bb0..6c51bbc437eb 100644
--- a/pkgs/tools/networking/persepolis/default.nix
+++ b/pkgs/tools/networking/persepolis/default.nix
@@ -27,7 +27,7 @@ buildPythonApplication rec {
     hash = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [
+  patches = [
     # Upstream does currently not allow building from source on macOS. These patches can likely
     # be removed if https://github.com/persepolisdm/persepolis/issues/943 is fixed upstream
     ./0001-Allow-building-on-darwin.patch
