From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airdrop-cli: init at 0-unstable-2024-04-13
Date: Mon, 11 Nov 2024 13:26:02 +0000
Message-ID: <355209.patch.8ea963f28d94@nixpkgs.nixlore.dev>
In-Reply-To: <355209@nixpkgs.nixlore.dev>
References: <355209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355209/commits/8ea963f28d94c6ec3658990fe847fb71df929bb1
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airdrop-cli/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ai/airdrop-cli/package.nix

diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
new file mode 100644
index 000000000000..805fd28bcbbd
--- /dev/null
+++ b/pkgs/by-name/ai/airdrop-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  swift,
+  swiftPackages,
+  swiftpm,
+}:
+
+# Doesn't build without using the same stdenv (and Clang) to build swift
+swiftPackages.stdenv.mkDerivation {
+  pname = "airdrop-cli";
+  version = "0-unstable-2024-04-13";
+
+  src = fetchFromGitHub {
+    owner = "vldmrkl";
+    repo = "airdrop-cli";
+    rev = "dcdd570c3af3aae509ba7ad9fb26782b427f3a1a";
+    hash = "sha256-7gKKeedRayf27XrOhntu41AMXgxc7fqJRE8Jhbihh3o=";
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    description = "Use Airdrop from the CLI on macOS written in Swift";
+    homepage = "https://github.com/vldmrkl/airdrop-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Enzime ];
+    mainProgram = "airdrop";
+    platforms = lib.platforms.darwin;
+  };
+}
