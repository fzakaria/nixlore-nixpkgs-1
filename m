From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] satdump: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:58 +0000
Message-ID: <579597.patch.0f756711fb04@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/0f756711fb04e75a72c80a2b61e1eb36a6d0f37a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091958.mpwQUprJKF16GsM5jrzjVUKitG9ezoRqQzI8LxT0vFc@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/sa/satdump/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
index 6572579ee01e..e4a8da23a1d0 100644
--- a/pkgs/by-name/sa/satdump/package.nix
+++ b/pkgs/by-name/sa/satdump/package.nix
@@ -97,6 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ (lib.cmakeBool "BUILD_GUI" withGUI) ];
 
+  postInstall = ''
+    install -Dm644 ../satdump.appdata.xml $out/share/metainfo/org.satdump.satdump.metainfo.xml
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
