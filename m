From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap-cli: init at commit 9b9c9f1
Date: Wed, 17 Apr 2024 05:06:04 +0000
Message-ID: <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
In-Reply-To: <304721@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721/commits/7041e60248e5f050b8d253d48919aaf01cf5423e
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldap-cli/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ll/lldap-cli/package.nix

diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
new file mode 100644
index 000000000000..86059b048d69
--- /dev/null
+++ b/pkgs/by-name/ll/lldap-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  resholve,
+
+  bash,
+  coreutils,
+  curl,
+  gnugrep,
+  gnused,
+  jq,
+  lldap,
+  util-linux,
+}:
+
+resholve.mkDerivation {
+  pname = "lldap-cli";
+  version = "0-unstable-2024-05-15";
+
+  src = fetchFromGitHub {
+    owner = "ibizaman";
+    repo = "lldap-cli";
+    rev = "65c4102ab0b314593d69c02a803a11ba1853978f";
+    hash = "sha256-Ip1FkDrIsphi0GjP805Y8Gii16x7v/fsHtDUOzxie0w=";
+  };
+
+  solutions = {
+    default = {
+      scripts = [ "bin/lldap-cli" ];
+      interpreter = lib.getExe bash;
+      inputs = [
+        coreutils
+        curl
+        gnugrep
+        gnused
+        jq
+        lldap
+        util-linux
+      ];
+      keep = {
+        "$value" = true;
+      };
+    };
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 $src/lldap-cli $out/bin/lldap-cli
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command line interface for LLDAP";
+    homepage = "https://github.com/ibizaman/lldap-cli";
+    license = lib.licenses.gpl3;
+    mainProgram = "lldap-cli";
+    maintainers = with lib.maintainers; [ ibizaman ];
+    platforms = lib.platforms.all;
+  };
+}
