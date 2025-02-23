From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart-sass: dedupe binary
Date: Sun, 23 Feb 2025 20:49:42 +0000
Message-ID: <384602.patch.0bd7f95e4588@nixpkgs.nixlore.dev>
In-Reply-To: <384602@nixpkgs.nixlore.dev>
References: <384602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384602/commits/0bd7f95e4588643f2c2d403b38d8a2fe44b0fc73
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dart-sass/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/dart-sass/package.nix b/pkgs/by-name/da/dart-sass/package.nix
index a69654f052f2..f4fcac902c06 100644
--- a/pkgs/by-name/da/dart-sass/package.nix
+++ b/pkgs/by-name/da/dart-sass/package.nix
@@ -46,6 +46,11 @@ buildDartApplication rec {
 
   dartCompileFlags = [ "--define=version=${version}" ];
 
+  postInstall = ''
+    # dedupe identiall binaries
+    ln -rsf $out/bin/{,dart-}sass
+  '';
+
   passthru = {
     inherit embedded-protocol-version embedded-protocol;
     updateScript = ./update.sh;
