From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librenms-agent: init at 1.2.6b5
Date: Mon, 30 Jun 2025 12:13:47 +0000
Message-ID: <421228.patch.eaa386b58768@nixpkgs.nixlore.dev>
In-Reply-To: <421228@nixpkgs.nixlore.dev>
References: <421228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421228/commits/eaa386b587682b9149da693893b6af679215cceb
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms-agent/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/librenms-agent/package.nix

diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
new file mode 100644
index 000000000000..284b0f9272cd
--- /dev/null
+++ b/pkgs/by-name/li/librenms-agent/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  testers,
+  librenms-agent,
+}:
+
+stdenv.mkDerivation {
+  pname = "librenms-agent";
+  version = "1.2.6b5";
+
+  src = fetchFromGitHub {
+    owner = "librenms";
+    repo = "librenms-agent";
+    # upstream provides no git tags
+    rev = "def5f830b3672526c4353a92a1804485f645733c";
+    hash = "sha256-rzwSYJlor1LMGWDP4i/UYmuRccH0NflMC/fXDNd7QXA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0750 check_mk_agent -t $out/bin/
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion { package = librenms-agent; };
+  };
+
+  meta = {
+    description = "Agent that provides data to LibreNMS";
+    homepage = "https://github.com/librenms/librenms-agent";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.Nebucatnetzer ];
+    platforms = lib.platforms.linux;
+    mainProgram = "check_mk_agent";
+  };
+}
