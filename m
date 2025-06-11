From: "Malte Poll" <1780588+malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tweag-credential-helper: init at 0.0.5
Date: Wed, 11 Jun 2025 13:40:43 +0000
Message-ID: <415858.patch.d1e3f99433a4@nixpkgs.nixlore.dev>
In-Reply-To: <415858@nixpkgs.nixlore.dev>
References: <415858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415858/commits/d1e3f99433a44bd90f6b6aef490ad94142f3e6f3
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tw/tweag-credential-helper/package.nix    | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/tw/tweag-credential-helper/package.nix

diff --git a/pkgs/by-name/tw/tweag-credential-helper/package.nix b/pkgs/by-name/tw/tweag-credential-helper/package.nix
new file mode 100644
index 000000000000..76f2990fb296
--- /dev/null
+++ b/pkgs/by-name/tw/tweag-credential-helper/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tweag-credential-helper";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "tweag";
+    repo = "credential-helper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yUDUvj4/Ej+7/LFGSehPK8g9Z5Il9+II8CuFt9ML+EU=";
+  };
+
+  vendorHash = "sha256-uPQwJ61ikuUjHdkqlSGhosqTjZqTSKc+TpSWblSGb0E=";
+
+  env.CGO_ENABLED = "0";
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  subPackages = [
+    "cmd/credential-helper"
+  ];
+
+  postInstall = "mv $out/bin/credential-helper $out/bin/tweag-credential-helper";
+
+  passthru.updateScript = nix-update-script { };
+
+  # Tests currently expect to run under Bazel
+  # and are not compatible with the Go test runner due to path differences.
+  # The issue needs to be resolved upstream.
+  doCheck = false;
+
+  meta = {
+    description = "Credential helper framework and agent for Bazel and similar tools implementing the credential-helper spec";
+    homepage = "https://github.com/tweag/credential-helper";
+    changelog = "https://github.com/tweag/credential-helper/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "tweag-credential-helper";
+    maintainers = with lib.maintainers; [
+      malt3
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
