From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libgudev: skip tests when udev is not from systemd
Date: Fri, 09 May 2025 11:56:06 +0000
Message-ID: <405551.patch.543e7410d02b@nixpkgs.nixlore.dev>
In-Reply-To: <405551@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551/commits/543e7410d02bc850b3ccddcad3ddc9fb954b7af3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgudev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgudev/package.nix b/pkgs/by-name/li/libgudev/package.nix
index ee82d06c45e9..0bec29a5319c 100644
--- a/pkgs/by-name/li/libgudev/package.nix
+++ b/pkgs/by-name/li/libgudev/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     umockdev
   ];
 
-  doCheck = withIntrospection;
+  doCheck = withIntrospection && udev.passthru.features.withSystemd;
   mesonFlags = [
     (lib.mesonEnable "introspection" withIntrospection)
     (lib.mesonEnable "vapi" withIntrospection)
