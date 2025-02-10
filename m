From: "Cassie Cheung" <me@soopy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roundcube: temporarily disable symlinks check
Date: Mon, 10 Feb 2025 08:13:51 +0000
Message-ID: <380835.patch.c5cd0ac769d5@nixpkgs.nixlore.dev>
In-Reply-To: <380835@nixpkgs.nixlore.dev>
References: <380835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380835/commits/c5cd0ac769d51c7d03c72057c787fcf5f2b78dc0
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the current release upstream ships a broken symlink. Disable the
check until the next release which should contain a proper .htaccess
file.
---
 pkgs/servers/roundcube/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
index 15b6ca2544e9..f8b50b66fcea 100644
--- a/pkgs/servers/roundcube/default.nix
+++ b/pkgs/servers/roundcube/default.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  # FIXME: this should be removed after upstream releases the update forcing the use of public_html.
+  dontCheckForBrokenSymlinks = true;
+
   installPhase = ''
     mkdir $out
     cp -r * $out/
