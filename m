From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kea: disable on darwin
Date: Sat, 17 May 2025 09:41:30 +0000
Message-ID: <407866.patch.198377e96609@nixpkgs.nixlore.dev>
In-Reply-To: <407866@nixpkgs.nixlore.dev>
References: <407866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407866/commits/198377e96609a1d44f6794956120f5398cc5ee0c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure since 2024-12 and I lack interest in debugging this for darwin.
---
 pkgs/by-name/ke/kea/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 2fe932782648..842543c95206 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -100,6 +100,8 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    # error: implicit instantiation of undefined template 'std::char_traits<unsigned char>'
+    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://downloads.isc.org/isc/kea/${version}/Kea-${version}-ReleaseNotes.txt";
     homepage = "https://kea.isc.org/";
     description = "High-performance, extensible DHCP server by ISC";
