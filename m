From: "Joshua Park" <123624726+joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonup-rs: init at 0.9.0
Date: Fri, 30 May 2025 06:16:20 +0000
Message-ID: <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
In-Reply-To: <412257@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257/commits/e5854a6288976e9ccf7197b23a3cbf089d9006d8
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonup-rs/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/protonup-rs/package.nix

diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
new file mode 100644
index 000000000000..571e8058092a
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-rs/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "protonup-rs";
+  version = "0.9.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-OVdoXe83lH6wjYb36tT4P3sG1w6NdWhRYC0L3v8USs4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-qESp4z3HRe414Ro04NuiVNy0j/zJUmII4Gbacs3Bc48=";
+
+  checkFlags = [
+    # Requires internet access
+    "--skip=downloads::tests"
+  ];
+
+  meta = {
+    description = "Rust app to install and update GE-Proton for Steam, and Wine-GE for Lutris";
+    homepage = "https://github.com/auyer/Protonup-rs";
+    changelog = "https://github.com/auyer/Protonup-rs/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      joshprk
+    ];
+    mainProgram = "protonup-rs";
+  };
+})
