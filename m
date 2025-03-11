From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfprint-2-tod1-vfs0090: mark broken
Date: Tue, 11 Mar 2025 07:35:52 +0000
Message-ID: <388905.patch.392773a15445@nixpkgs.nixlore.dev>
In-Reply-To: <388905@nixpkgs.nixlore.dev>
References: <388905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388905/commits/392773a15445c850f7299ebdacaef0bf2c7a7ad8
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package does not compile against recent libfprint-tod anymore and
upstream hasn't seen updates since 2020.
---
 pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix b/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix
index 7d0d006dbb4c..7cd609484408 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix
@@ -66,5 +66,8 @@ stdenv.mkDerivation {
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ valodim ];
+    # Does not compile against libfprint-tod, hasn't seen any maintenance
+    # since 2020.
+    broken = true;
   };
 }
