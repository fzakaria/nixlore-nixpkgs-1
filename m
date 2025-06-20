From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pullomatic: init at 0.2.2
Date: Fri, 20 Jun 2025 11:27:04 +0000
Message-ID: <418408.patch.ce2b5cc39f6a@nixpkgs.nixlore.dev>
In-Reply-To: <418408@nixpkgs.nixlore.dev>
References: <418408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418408/commits/ce2b5cc39f6a3fab3d90d8d39cf4d3a6314f8f0f
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pullomatic/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pu/pullomatic/package.nix

diff --git a/pkgs/by-name/pu/pullomatic/package.nix b/pkgs/by-name/pu/pullomatic/package.nix
new file mode 100644
index 000000000000..b5cf431dfc10
--- /dev/null
+++ b/pkgs/by-name/pu/pullomatic/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  libgit2,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pullomatic";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "fooker";
+    repo = "pullomatic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qPuJ2mqbqQQxncsz5DexOYyNctIInX0Of5mdAGu/t/M=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-+B/DzDaF3qQlPzjh97CBMAseyeUClgsgzE0EJ8kTlqg=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    libgit2
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automates Git repository syncing through pure configuration";
+    homepage = "https://github.com/fooker/pullomatic";
+    license = lib.licenses.mit;
+    mainProgram = "pullomatic";
+    maintainers = with lib.maintainers; [ fooker ];
+  };
+})
