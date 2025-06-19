From: "kawayww" <kawayww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tola: init at 0.4.1
Date: Thu, 19 Jun 2025 13:45:00 +0000
Message-ID: <418162.patch.dd35f74ce8ad@nixpkgs.nixlore.dev>
In-Reply-To: <418162@nixpkgs.nixlore.dev>
References: <418162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418162/commits/dd35f74ce8ad9f9a8d869250965c1d02983f0141
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tola/package.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/to/tola/package.nix

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
new file mode 100644
index 000000000000..26d310d506bf
--- /dev/null
+++ b/pkgs/by-name/to/tola/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tola";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "KawaYww";
+    repo = "tola";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SItwtT5zQaK17m1Vp9xkxAFKYT22glIUbBv8CB92Rps=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-bDQHdBxj4rarNnZDmPsClDaOqrdMCzM5usWX+9raYOU=";
+
+  # There are not any tests in source project.
+  doCheck = false;
+
+  meta = {
+    description = "A static site generator for typst-based blog, written in Rust";
+    homepage = "https://github.com/KawaYww/tola";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kawayww
+    ];
+  };
+})
