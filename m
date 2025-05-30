From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/74] valijson: fix QtJsonAdapter int64 truncation, add standard metadata
Date: Fri, 30 May 2025 06:59:47 +0000
Message-ID: <412266.patch.65d3f89e9f94@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/65d3f89e9f942c31fa0acd3eaa0a0642c232e82c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtJsonAdapter's isInteger()/getInteger() used QJsonValue::toInt(),
which is 32-bit, so integral values outside int32 range (e.g. a
uint32 CRC) either failed "type": "integer" schema checks or got
silently truncated; switch to toInteger() (64-bit).

Also add strictDeps/__structuredAttrs/separateDebugInfo, a
nix-update-script, and a maintainer.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/va/valijson/package.nix          | 16 +++++++++++++
 .../va/valijson/qtjson-adapter-int64.patch    | 23 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/va/valijson/qtjson-adapter-int64.patch

diff --git a/pkgs/by-name/va/valijson/package.nix b/pkgs/by-name/va/valijson/package.nix
index a08d7cc64ff6..029700436519 100644
--- a/pkgs/by-name/va/valijson/package.nix
+++ b/pkgs/by-name/va/valijson/package.nix
@@ -3,12 +3,17 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valijson";
   version = "1.1.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
   src = fetchFromGitHub {
     owner = "tristanpenman";
     repo = "valijson";
@@ -16,14 +21,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1bZPc+oSaKy7OuHqXDbswbVhNPm6273IeCh/Q48STZI=";
   };
 
+  # QtJsonAdapter's isInteger()/getInteger() use QJsonValue::toInt() (32-bit),
+  # so integral values outside int32 range (e.g. a uint32 CRC) either fail
+  # "type": "integer" schema checks or get silently truncated. Still present
+  # upstream as of this release. TODO: Upstream.
+  patches = [
+    ./qtjson-adapter-int64.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Header-only C++ library for JSON Schema validation, with support for many popular parsers";
     homepage = "https://github.com/tristanpenman/valijson";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
   };
 })
diff --git a/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch b/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch
new file mode 100644
index 000000000000..32d8d352dd36
--- /dev/null
+++ b/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch
@@ -0,0 +1,23 @@
+diff --git a/include/valijson/adapters/qtjson_adapter.hpp b/include/valijson/adapters/qtjson_adapter.hpp
+--- a/include/valijson/adapters/qtjson_adapter.hpp
++++ b/include/valijson/adapters/qtjson_adapter.hpp
+@@ -338,7 +338,7 @@
+     bool getInteger(int64_t &result) const
+     {
+         if (m_value.isDouble()) {
+-            result = m_value.toInt();
++            result = m_value.toInteger();
+             return true;
+         }
+ 
+@@ -417,8 +417,8 @@
+ 
+     bool isInteger() const
+     {
+-        //toInt returns the default value (0, 1) if the value is not a whole number
+-        return m_value.isDouble() && (m_value.toInt(0) == m_value.toInt(1));
++        //toInteger returns the default value (0, 1) if the value is not a whole number representable as qint64
++        return m_value.isDouble() && (m_value.toInteger(0) == m_value.toInteger(1));
+     }
+ 
+     bool isNull() const
