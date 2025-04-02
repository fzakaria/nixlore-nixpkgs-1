From: "3pleX-dev" <afuadajoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbytesize: fix unreproducible builds by compiling .pyc files in the build phase
Date: Wed, 02 Apr 2025 13:24:44 +0000
Message-ID: <395486.patch.36d16142dc7d@nixpkgs.nixlore.dev>
In-Reply-To: <395486@nixpkgs.nixlore.dev>
References: <395486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395486/commits/36d16142dc7d5b9a8f5a81898aaab319b1793385
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbytesize/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
index ae268b88b83c..48619381acda 100644
--- a/pkgs/by-name/li/libbytesize/package.nix
+++ b/pkgs/by-name/li/libbytesize/package.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     substituteInPlace $out/${python3Packages.python.sitePackages}/bytesize/bytesize.py \
       --replace-fail 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"
+
+    # Force compilation of .pyc files to make them deterministic
+    ${python3Packages.python.interpreter} -m compileall $out/${python3Packages.python.sitePackages}/bytesize
   '';
 
   pythonImportsCheck = [ "bytesize" ];
