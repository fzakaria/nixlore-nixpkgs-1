From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soplex: init at 7.1.0
Date: Sun, 10 Dec 2023 08:22:08 +0000
Message-ID: <273296.patch.f701112c6bab@nixpkgs.nixlore.dev>
In-Reply-To: <273296@nixpkgs.nixlore.dev>
References: <273296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273296/commits/f701112c6bab3f0e8cd32c9a1946eacfc1f8dbc2
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soplex/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/so/soplex/package.nix

diff --git a/pkgs/by-name/so/soplex/package.nix b/pkgs/by-name/so/soplex/package.nix
new file mode 100644
index 000000000000..d4672a0b8ba3
--- /dev/null
+++ b/pkgs/by-name/so/soplex/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soplex";
+  version = "7.1.0";
+
+  src = fetchFromGitHub {
+    owner = "scipopt";
+    repo = "soplex";
+    rev = "release-${builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version}";
+    hash = "sha256-yoXqfaSGYLHJbUcmBkxhmik553L/9XZtb7FjouaIGCg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://scipopt.org";
+    description = "Sequential object-oriented simPlex";
+    license = with lib.licenses; [ asl20 ];
+    mainProgram = "soplex";
+    maintainers = with lib.maintainers; [ david-r-cox ];
+    platforms = lib.platforms.unix;
+  };
+})
