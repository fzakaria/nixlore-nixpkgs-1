From: "Maximilian Knespel" <mxmlnkn@github.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python3Packages.indexed-zstd: Fix compilation error with Python 3.12+
Date: Mon, 04 Mar 2024 12:30:47 +0000
Message-ID: <293224.patch.3ef984c5da26@nixpkgs.nixlore.dev>
In-Reply-To: <293224@nixpkgs.nixlore.dev>
References: <293224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293224/commits/3ef984c5da26ccab1831a26172bf88c81c0fbc0a
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/indexed-zstd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
index fee2bf675cb4..88cb6f05930a 100644
--- a/pkgs/development/python-modules/indexed-zstd/default.nix
+++ b/pkgs/development/python-modules/indexed-zstd/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
 
   buildInputs = [ zstd.dev ];
 
+  postPatch = "cython -3 --cplus indexed_zstd/indexed_zstd.pyx";
+
   # has no tests
   doCheck = false;
 
