From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] holo-cli: init at 0.5.0
Date: Tue, 29 Apr 2025 10:10:51 +0000
Message-ID: <402789.patch.b242ada52054@nixpkgs.nixlore.dev>
In-Reply-To: <402789@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789/commits/b242ada52054b8f98dccd08c86823f68708048d1
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holo-cli/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ho/holo-cli/package.nix

diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
new file mode 100644
index 000000000000..6816036a48f1
--- /dev/null
+++ b/pkgs/by-name/ho/holo-cli/package.nix
@@ -0,0 +1,47 @@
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
+  pname = "holo-cli";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "holo-routing";
+    repo = "holo-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f34M3U7pitWuH1UQa4uJ/scIOAZiUtDXijOk8wZEm+c=";
+  };
+
+  cargoHash = "sha256-s2em9v4SRQdC0aCD4ZXyhNNYnVKkg9XFzxkOlEFHmL0=";
+  passthru.updateScript = nix-update-script { };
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
+  meta = {
+    description = "Holo` Command Line Interface";
+    homepage = "https://github.com/holo-routing/holo-cli";
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ themadbit ];
+    license = lib.licenses.mit;
+    mainProgram = "holo-cli";
+    platforms = lib.platforms.all;
+  };
+})
