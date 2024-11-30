From: "Athene Noctua" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] libcamera: re-sign IPA modules after fixup (#353336)
Date: Sat, 30 Nov 2024 14:17:52 +0000
Message-ID: <360437.patch.b9274aa7a594@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/b9274aa7a594d22b665c350b84a5ad0978caf36c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
