From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libdvdnav_4_2_1: Tell the configuration script to use the specified C compiler
Date: Sat, 25 May 2024 05:58:39 +0000
Message-ID: <314507.patch.6715ab49bd58@nixpkgs.nixlore.dev>
In-Reply-To: <314507@nixpkgs.nixlore.dev>
References: <314507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314507/commits/6715ab49bd58a5c24e59f6a97fc375d2ea7ebb08
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdvdnav/4.2.1.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libdvdnav/4.2.1.nix b/pkgs/development/libraries/libdvdnav/4.2.1.nix
index 77ed6ea57a4b..50a2f5d95905 100644
--- a/pkgs/development/libraries/libdvdnav/4.2.1.nix
+++ b/pkgs/development/libraries/libdvdnav/4.2.1.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
   # See INSTALL inside the upstream source for detail.
   configureScript = "./configure2";
 
+  configureFlags = [
+    "--cc=${stdenv.cc.targetPrefix}cc"
+  ];
+
   preConfigure = ''
     mkdir -p $out
   '';
