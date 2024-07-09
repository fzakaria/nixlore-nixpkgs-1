From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omekasy: init at 1.2.3
Date: Tue, 09 Jul 2024 05:09:35 +0000
Message-ID: <325744.patch.2d227405686e@nixpkgs.nixlore.dev>
In-Reply-To: <325744@nixpkgs.nixlore.dev>
References: <325744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325744/commits/2d227405686e608b7e4a75d9babc5abcd8732030
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omekasy/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/om/omekasy/package.nix

diff --git a/pkgs/by-name/om/omekasy/package.nix b/pkgs/by-name/om/omekasy/package.nix
new file mode 100644
index 000000000000..dd3ffe63425b
--- /dev/null
+++ b/pkgs/by-name/om/omekasy/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "omekasy";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "ikanago";
+    repo = "omekasy";
+    rev = "v${version}";
+    hash = "sha256-oPhO+gRWrwgABc+gGXnIC519F5XVvewUHo2y54RoE4U=";
+  };
+
+  cargoHash = "sha256-6GjNn7FAcAihqNhPD18sUFe40ZQwXmFEQmoZNZL2trQ=";
+
+  buildNoDefaultFeatures = stdenv.targetPlatform.isWasi;
+
+  meta = {
+    description = "Command line application that converts alphanumeric characters to various styles defined in Unicode";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jcaesar ];
+    homepage = "https://github.com/ikanago/omekasy";
+    mainProgram = "omekasy";
+  };
+}
