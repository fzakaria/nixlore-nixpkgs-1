From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] holo-daemon: init at 0.7.0
Date: Tue, 29 Apr 2025 10:10:52 +0000
Message-ID: <402789.patch.60c420a6078e@nixpkgs.nixlore.dev>
In-Reply-To: <402789@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789/commits/60c420a6078e3d82dbf223fd01bb537e865974f0
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holo-daemon/package.nix | 61 +++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ho/holo-daemon/package.nix

diff --git a/pkgs/by-name/ho/holo-daemon/package.nix b/pkgs/by-name/ho/holo-daemon/package.nix
new file mode 100644
index 000000000000..c704a02c5e59
--- /dev/null
+++ b/pkgs/by-name/ho/holo-daemon/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  protobuf,
+  pcre2,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "holo-daemon";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "holo-routing";
+    repo = "holo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wASY+binAflxaXjKdSfUXS8jgdEHjdIF3AOzjN/a1Fo=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  cargoHash = "sha256-5X6a86V3Y9+KK0kGbS/ovelqXyLv15gQRFI7GhiYBjY=";
+
+  # Use rust nightly features
+  RUSTC_BOOTSTRAP = 1;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf
+  ];
+  buildInputs = [
+    pcre2
+  ];
+
+  # Might not be needed if latest nightly compiler version is used
+  preConfigure = ''
+    # Find all lib.rs and main.rs files and add required unstable features
+    # Add the feature flag at the top of the file if not present`
+    find . -name "lib.rs" -o -name "main.rs" | while read -r file; do
+      for feature in extract_if let_chains hash_extract_if; do
+        if ! grep -q "feature.*$feature" "$file"; then
+          sed -i "1i #![feature($feature)]" "$file"
+        fi
+      done
+    done
+  '';
+
+  meta = {
+    description = "`holo` daemon that provides the routing protocols, tools and policies";
+    homepage = "https://github.com/holo-routing/holo";
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ themadbit ];
+    license = lib.licenses.mit;
+    mainProgram = "holod";
+    platforms = lib.platforms.linux;
+  };
+})
