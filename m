From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-gg: init at 0.1.1
Date: Thu, 16 Jan 2025 02:36:02 +0000
Message-ID: <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
In-Reply-To: <374196@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196/commits/426eb62a5d9184c3291928456cdb1c378ba56d9f
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-gg/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-gg/package.nix

diff --git a/pkgs/by-name/ca/cargo-gg/package.nix b/pkgs/by-name/ca/cargo-gg/package.nix
new file mode 100644
index 000000000000..58b02731dba6
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-gg/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-gg";
+  version = "0.1.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.scd31.com";
+    owner = "stephen";
+    repo = "cargo-gg";
+    tag = "v${version}";
+    hash = "sha256-SnxMY8HDVIVp6zNGFiGZDJK0B76rktKhOw/Xtad96SA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-TSvYUkRs0e7Bf6YwFcRYEc4QrHfZV6/dCZPki5a11B0=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Cargo wrapper that calls you a good girl if your commands succeed (but only after they fail)";
+    mainProgram = "cargo-gg";
+    homepage = "https://gitlab.scd31.com/stephen/cargo-gg";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
