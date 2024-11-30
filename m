From: "Athene Noctua" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: re-sign IPA modules after fixup (#353336)
Date: Sat, 30 Nov 2024 06:49:33 +0000
Message-ID: <360324.patch.a94100100f0c@nixpkgs.nixlore.dev>
In-Reply-To: <360324@nixpkgs.nixlore.dev>
References: <360324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360324/commits/a94100100f0cad5d7f4722e709c467f7869cc5e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9274aa7a594d22b665c350b84a5ad0978caf36c)
---
 pkgs/by-name/li/libcamera/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index f576c74cc824..cd056cbf3074 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -51,6 +51,10 @@ stdenv.mkDerivation rec {
     install -D ${./ipa-priv-key.pem} src/ipa-priv-key.pem
   '';
 
+  postFixup = ''
+    ../src/ipa/ipa-sign-install.sh src/ipa-priv-key.pem $out/lib/libcamera/ipa_*.so
+  '';
+
   strictDeps = true;
 
   buildInputs = [
