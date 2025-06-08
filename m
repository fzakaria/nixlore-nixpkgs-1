From: "e0" <eliasoderso@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] kutt: init at 3.2.3
Date: Sun, 08 Jun 2025 16:14:16 +0000
Message-ID: <415055.patch.084c995d55d9@nixpkgs.nixlore.dev>
In-Reply-To: <415055@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055/commits/084c995d55d961cf4c1ab474162b151ee1772aa2
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kutt/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ku/kutt/package.nix

diff --git a/pkgs/by-name/ku/kutt/package.nix b/pkgs/by-name/ku/kutt/package.nix
new file mode 100644
index 000000000000..8548ab7e9764
--- /dev/null
+++ b/pkgs/by-name/ku/kutt/package.nix
@@ -0,0 +1,32 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  python3,
+  stdenv,
+  nodejs_22,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "kutt";
+  version = "3.2.3";
+
+  src = fetchFromGitHub {
+    owner = "thedevs-network";
+    repo = "kutt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mBfwgSTyE8qGdPLrR0w9yBgs/KL+rJ/EmepHJMpGF6Y=";
+  };
+
+  npmDepsHash = "sha256-6TCPP8CNcDfVYFt0/dkL/TZ/H2ATJJDCbx8LiGCEvsc=";
+
+  dontNpmBuild = true;
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  meta = {
+    description = "Free modern URL shortener";
+    homepage = "https://kutt.it";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ e0 ];
+  };
+})
