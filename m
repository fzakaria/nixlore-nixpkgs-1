From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] protobuf: add hook to provide protoc path
Date: Thu, 02 Jan 2025 08:17:45 +0000
Message-ID: <370155.patch.a9d5785365b8@nixpkgs.nixlore.dev>
In-Reply-To: <370155@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155/commits/a9d5785365b8fc79189b924143b062ce062b1825
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/protobuf/generic.nix            | 23 +++++++++++--------
 .../libraries/protobuf/setup-hook.sh          |  9 ++++++++
 2 files changed, 22 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/protobuf/setup-hook.sh

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index f8cfa4daff03..d528262e3180 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -13,6 +13,7 @@
   zlib,
   version,
   hash,
+  replaceVars,
   versionCheckHook,
 
   # downstream dependencies
@@ -36,9 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder version "29") ''
     substituteInPlace src/google/protobuf/testing/googletest.cc \
-      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
+      --replace-fail 'tmpnam(b)' '"'$TMPDIR'/foo"'
   '';
 
   patches = lib.optionals (lib.versionOlder version "22") [
@@ -50,15 +51,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs =
-    [
-      cmake
-    ]
-    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      # protoc of the same version must be available for build. For non-cross builds, it's able to
-      # re-use the executable generated as part of the build
+  # hook to provide the path to protoc executable, used at build time
+  build_protobuf =
+    if (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) then
       buildPackages."protobuf_${lib.versions.major version}"
-    ];
+    else
+      (placeholder "out");
+  setupHook = ./setup-hook.sh;
+
+  nativeBuildInputs = [
+    cmake
+  ];
 
   buildInputs = [
     gtest
diff --git a/pkgs/development/libraries/protobuf/setup-hook.sh b/pkgs/development/libraries/protobuf/setup-hook.sh
new file mode 100644
index 000000000000..a41f112ab2aa
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/setup-hook.sh
@@ -0,0 +1,9 @@
+ProtobufCMakeFlags() {
+  cmakeFlagsArray+=(
+    -DPROTOC_EXE="@build_protobuf@/bin/protoc"
+    -DProtobuf_PROTOC_EXE="@build_protobuf@/bin/protoc"
+    -DProtobuf_PROTOC_EXECUTABLE="@build_protobuf@/bin/protoc"
+  )
+}
+
+preConfigureHooks+=(ProtobufCMakeFlags)
