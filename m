From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] matrix-nio: fix compatibility with alternative homeservers
Date: Sat, 16 Dec 2023 23:55:31 +0000
Message-ID: <274848.patch.82714e45ed65@nixpkgs.nixlore.dev>
In-Reply-To: <274848@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848/commits/82714e45ed6510ff552bc1475c948647dbf98995
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, conduit.rs.

Those patches are sent to upstream, waiting for inclusion and a release.
In the meantime…

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .../python-modules/matrix-nio/default.nix     | 33 ++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 9a284a7f3478..1b531367309a 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   poetry-core,
@@ -52,7 +53,37 @@ buildPythonPackage rec {
     hash = "sha256-XlswVHLvKOi1qr+I7Mbm4IBjn1DG7glgDsNY48NA5Ew=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  patches = [
+    # Those two patches makes `matrix-nio` more compatible with alternative
+    # Matrix homeservers like conduit.rs. They are critical for… well using this library…
+    # https://github.com/matrix-nio/matrix-nio/pull/483
+    (fetchpatch {
+      url = "https://github.com/matrix-nio/matrix-nio/commit/5c1a393fa16d5310e458539d64c25e0c2034a025.patch";
+      hash = "sha256-C39eufMI/HITnElEBpj0jBUIn3m0/XxXdxRdz1fhXhs=";
+    })
+    # https://github.com/matrix-nio/matrix-nio/pull/482
+    (fetchpatch {
+      url = "https://github.com/matrix-nio/matrix-nio/pull/482/commits/64c646edb918fe7ef57a6f9d76d95c24d3c41c07.patch";
+      hash = "sha256-SllZV+gBMjqfX9BUD1OrmZpy617c2FO110As9hw5mS0=;";
+    })
+    # https://github.com/matrix-nio/matrix-nio/pull/486
+    (fetchpatch {
+      url = "https://github.com/matrix-nio/matrix-nio/pull/486/commits/7826f7a1fa2bf55fd4ae32292550237a3dd65ef7.patch";
+      hash = "sha256-vT12I+DOyNLZrkG7LzlgWFminEfKfrQDZ6Fokz1gUsE=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'aiofiles = "^0.6.0"' 'aiofiles = "*"' \
+      --replace 'h11 = "^0.12.0"' 'h11 = "*"' \
+      --replace 'cachetools = { version = "^4.2.1", optional = true }' 'cachetools = { version = "*", optional = true }' \
+      --replace 'aiohttp-socks = "^0.7.0"' 'aiohttp-socks = "*"'
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
 
   propagatedBuildInputs = [
     aiofiles
