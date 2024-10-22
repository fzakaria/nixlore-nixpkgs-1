From: "jdev082" <jdev082@jdev.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junest: fix --version flag
Date: Tue, 22 Oct 2024 22:26:42 +0000
Message-ID: <350561.patch.0f4ede258d2b@nixpkgs.nixlore.dev>
In-Reply-To: <350561@nixpkgs.nixlore.dev>
References: <350561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350561/commits/0f4ede258d2bd5bd7944d1113ae4cc49ac4f41a9
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jdev082 <jdev082@jdev.eu.org>
---
 pkgs/by-name/ju/junest/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
index 10f59b82adf6..4f2d89f9f6a0 100644
--- a/pkgs/by-name/ju/junest/package.nix
+++ b/pkgs/by-name/ju/junest/package.nix
@@ -14,11 +14,17 @@ stdenvNoCC.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/lib
     cp -r $src/bin/ $out/
     cp -r $src/lib/ $out/
+    # cp -r $src/VERSION $out/
+    substituteInPlace $out/bin/junest --replace-fail '$(cat "$JUNEST_BASE"/VERSION)' ${version}
     substituteInPlace $out/lib/core/common.sh --replace-fail "wget" ${lib.getExe wget}
+
+    runHook postInstall
   '';
 
   meta = {
