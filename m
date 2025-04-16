From: "Gabriel Smith" <ga29smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyang: propagate pcre2 dependency
Date: Wed, 16 Apr 2025 13:40:01 +0000
Message-ID: <399217.patch.8f0138fdc29e@nixpkgs.nixlore.dev>
In-Reply-To: <399217@nixpkgs.nixlore.dev>
References: <399217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399217/commits/8f0138fdc29e3bb9db61ac23d92bec6b515c3d0b
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre2.h is required at build-time for any dependents of libyang.
---
 pkgs/by-name/li/libyang/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libyang/package.nix b/pkgs/by-name/li/libyang/package.nix
index ca097a219486..93215e51fb84 100644
--- a/pkgs/by-name/li/libyang/package.nix
+++ b/pkgs/by-name/li/libyang/package.nix
@@ -25,12 +25,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-5oJV8gr2rwvSdpX5w3gmIw/LTrWtXVnl6oLr/soNTDk=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     pcre2
   ];
 
