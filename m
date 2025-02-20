From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] man-db: only build --with-col if we have col
Date: Thu, 20 Feb 2025 03:44:06 +0000
Message-ID: <383547.patch.e1e171fde859@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/e1e171fde85913f7b3850b0bb7327b24bf48574b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-db/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 29be3e9e87bf..d8d645113287 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
       "--with-systemdtmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"
       "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
       "--with-pager=less"
+    ]
+    ++ lib.optionals util-linuxMinimal.hasCol [
       "--with-col=${util-linuxMinimal}/bin/col"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
