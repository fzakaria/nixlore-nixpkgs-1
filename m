From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-the-package-names: init at 2.0.2042
Date: Sun, 11 Aug 2024 21:48:17 +0000
Message-ID: <333991.patch.8b88cf15ae17@nixpkgs.nixlore.dev>
In-Reply-To: <333991@nixpkgs.nixlore.dev>
References: <333991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333991/commits/8b88cf15ae174551d46fe12ea22e4688cd8fa386
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used for shell completions with `npm install`.
---
 .../al/all-the-package-names/package.nix      | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/al/all-the-package-names/package.nix

diff --git a/pkgs/by-name/al/all-the-package-names/package.nix b/pkgs/by-name/al/all-the-package-names/package.nix
new file mode 100644
index 000000000000..35410e4611d3
--- /dev/null
+++ b/pkgs/by-name/al/all-the-package-names/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "all-the-package-names";
+  version = "2.0.2042";
+
+  src = fetchFromGitHub {
+    owner = "nice-registry";
+    repo = "all-the-package-names";
+    tag = "v${version}";
+    hash = "sha256-663gKreskI6Fleg5YNYTmqXx0HBZS+as/yc/XGqtpVc=";
+  };
+
+  npmDepsHash = "sha256-YmSNf3rdQghHxNT/ziOqtpBx2MWAJb2NcG0KwPN6mmk=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "List of all the public package names on npm";
+    homepage = "https://github.com/nice-registry/all-the-package-names";
+    license = lib.licenses.mit;
+    mainProgram = "all-the-package-names";
+    maintainers = with lib.maintainers; [ donovanglover ];
+  };
+}
