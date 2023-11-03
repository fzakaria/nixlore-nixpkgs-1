From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mecab: fix build with clang 16
Date: Fri, 03 Nov 2023 22:40:38 +0000
Message-ID: <265344.patch.1fef1d87bbd7@nixpkgs.nixlore.dev>
In-Reply-To: <265344@nixpkgs.nixlore.dev>
References: <265344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265344/commits/1fef1d87bbd78ce1ab182bd721098fdc9a2f7afd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force the language mode to C++14. mecab-nodic uses several features that
have been removed from C++17.
---
 pkgs/tools/text/mecab/base.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/text/mecab/base.nix b/pkgs/tools/text/mecab/base.nix
index 572ec28c0750..ea572104238c 100644
--- a/pkgs/tools/text/mecab/base.nix
+++ b/pkgs/tools/text/mecab/base.nix
@@ -15,5 +15,9 @@ finalAttrs: {
     "--with-charset=utf8"
   ];
 
+  # mecab uses several features that have been removed in C++17.
+  # Force the language mode to C++14, so that it can compile with clang 16.
+  makeFlags = [ "CXXFLAGS=-std=c++14" ];
+
   doCheck = true;
 }
