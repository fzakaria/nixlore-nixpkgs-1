From: "nhnn" <nhnn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] simplesamlphp: init at 1.19.7
Date: Thu, 18 Apr 2024 20:06:08 +0000
Message-ID: <305132.patch.5b4649b2c6a5@nixpkgs.nixlore.dev>
In-Reply-To: <305132@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132/commits/5b4649b2c6a5bf62a748dfbe90d47a023f7fe62f
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplesamlphp/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/si/simplesamlphp/package.nix

diff --git a/pkgs/by-name/si/simplesamlphp/package.nix b/pkgs/by-name/si/simplesamlphp/package.nix
new file mode 100644
index 000000000000..8820d9168051
--- /dev/null
+++ b/pkgs/by-name/si/simplesamlphp/package.nix
@@ -0,0 +1,46 @@
+{ php
+, fetchFromGitHub
+, lib
+}:
+php.buildComposerProject (finalAttrs: {
+  pname = "simplesamlphp";
+  version = "1.19.7";
+
+  src = fetchFromGitHub {
+    owner = "simplesamlphp";
+    repo = "simplesamlphp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Qmy9fuZq8MBqvYV6/u3Dg92pHHicuUhdNeB22u4hwwA=";
+  };
+
+  php = php.buildEnv {
+    extensions =
+      { enabled
+      , all
+      }:
+      enabled
+      ++ (with all; [
+        dom
+        fileinfo
+        filter
+        xml
+        mbstring
+        openssl
+        session
+        simplexml
+        sodium
+        zlib
+        posix
+        intl
+      ]);
+  };
+
+  vendorHash = "sha256-FMFD0AXmD7Rq4d9+aNtGVk11YuOt40FWEqxvf+gBjmI=";
+
+  meta = {
+    description = "SimpleSAMLphp is an application written in native PHP that deals with authentication.";
+    homepage = "https://simplesamlphp.org";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ nhnn ];
+  };
+})
