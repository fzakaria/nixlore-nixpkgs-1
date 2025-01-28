From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python3Packages.cpycppyy: pre and postConfigure hooks
Date: Tue, 28 Jan 2025 10:32:37 +0000
Message-ID: <377524.patch.f25f7d8b7f9e@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/f25f7d8b7f9e2d57a84cc34d39c9756d0c2d09be
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpycppyy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index d3b58b9d4ad5..24ffece81610 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -45,7 +45,9 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   configurePhase = ''
+    runHook preConfigure
     sed -i "s|%cflags_placeholder%|return '${lib.optionalString stdenv.hostPlatform.isLinux "-pthread"} -std=c++2a'|" setup.py
+    runHook postConfigure
   '';
 
   pipInstallFlags = [
