From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] opentalk-recorder: init at 0.14.1
Date: Wed, 25 Jun 2025 15:24:39 +0000
Message-ID: <419925.patch.053f8ae3e3a2@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925/commits/053f8ae3e3a2d49efd8232b5e64165faddf3be1a
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentalk-recorder/package.nix | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/op/opentalk-recorder/package.nix

diff --git a/pkgs/by-name/op/opentalk-recorder/package.nix b/pkgs/by-name/op/opentalk-recorder/package.nix
new file mode 100644
index 000000000000..a3d9c962ce04
--- /dev/null
+++ b/pkgs/by-name/op/opentalk-recorder/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  glib,
+  gst_all_1,
+  livekit-libwebrtc,
+  versionCheckHook,
+  opentalk-controller,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opentalk-recorder";
+  version = "0.14.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.opencode.de";
+    owner = "opentalk";
+    repo = "recorder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/4HBb0CYSrT6p/ZvhIoSsH8/iHArth7Z+ZwmM+R7a5A=";
+  };
+
+  cargoHash = "sha256-MBatbEbVC/DfA+QpDonu2XzouFSZjFax8UiT0qLaAjk=";
+
+  postPatch = ''
+    # Dynamically link WebRTC instead of static
+    substituteInPlace $cargoDepsCopy/webrtc-sys-*/build.rs \
+      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+  ];
+
+  env.LK_CUSTOM_WEBRTC = livekit-libwebrtc;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    inherit (opentalk-controller.passthru) updateScript;
+  };
+
+  meta = {
+    description = "Secure video conferencing solution that was designed with productivity, digital sovereignty and privacy in mind";
+    homepage = "https://gitlab.opencode.de/opentalk/recorder";
+    changelog = "https://gitlab.opencode.de/opentalk/recorder/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+    mainProgram = "opentalk-recorder";
+  };
+})
