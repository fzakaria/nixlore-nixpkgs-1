From: "nhnn" <nhnn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] simplesamlphp: init at 1.19.7
Date: Thu, 16 May 2024 16:16:48 +0000
Message-ID: <312251.patch.0bc0302b1889@nixpkgs.nixlore.dev>
In-Reply-To: <312251@nixpkgs.nixlore.dev>
References: <312251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312251/commits/0bc0302b1889f53a5ee1979bcbf90209c09a6ba2
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplesamlphp/package.nix | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/si/simplesamlphp/package.nix

diff --git a/pkgs/by-name/si/simplesamlphp/package.nix b/pkgs/by-name/si/simplesamlphp/package.nix
new file mode 100644
index 000000000000..4364e22fa205
--- /dev/null
+++ b/pkgs/by-name/si/simplesamlphp/package.nix
@@ -0,0 +1,25 @@
+{
+  php,
+  fetchFromGitHub,
+  lib,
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
+  vendorHash = "sha256-FMFD0AXmD7Rq4d9+aNtGVk11YuOt40FWEqxvf+gBjmI=";
+
+  meta = {
+    description = "SimpleSAMLphp is an application written in native PHP that deals with authentication (SQL, .htpasswd, YubiKey, LDAP, PAPI, Radius).";
+    homepage = "https://simplesamlphp.org";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ nhnn ];
+  };
+})
