From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 08:35:48 +0000
Message-ID: <376043.patch.9cdac5fc5225@nixpkgs.nixlore.dev>
In-Reply-To: <376043@nixpkgs.nixlore.dev>
References: <376043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376043/commits/9cdac5fc5225c9aa1df4e8a1480255e728d3f8d2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apple-sdk/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 779ed45260ec..fa85a5ded31c 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -59,6 +59,12 @@ stdenvNoCC.mkDerivation (
 
     dontConfigure = true;
 
+    # TODO(@connorbaker):
+    # This is a quick fix unblock builds broken by https://github.com/NixOS/nixpkgs/pull/370750.
+    # Fails due to a reflexive symlink:
+    # $out/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/A/A
+    dontCheckForBrokenSymlinks = true;
+
     strictDeps = true;
 
     setupHooks = [
