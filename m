From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] libical: don't build examples
Date: Tue, 15 Jul 2025 10:59:42 +0000
Message-ID: <425387.patch.0dfc2d82d0ac@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/0dfc2d82d0ac5ecc94f2f9fd4072f81238811a0e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of these fails to link in a static build.  I've fixed it
upstream, but I don't think there's any value building the examples
in Nixpkgs regardless, so let's disable them.

Link: https://github.com/libical/libical/pull/932
---
 pkgs/by-name/li/libical/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index 6015ecb0a668..7eeed0f33b2c 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags =
     [
       "-DENABLE_GTK_DOC=False"
+      "-DLIBICAL_BUILD_EXAMPLES=False"
       "-DGOBJECT_INTROSPECTION=${if withIntrospection then "True" else "False"}"
       "-DICAL_GLIB_VAPI=${if withIntrospection then "True" else "False"}"
     ]
