From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] opentalk-obelisk: init at 0.19.4
Date: Wed, 25 Jun 2025 15:24:37 +0000
Message-ID: <419925.patch.6e572f402604@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925/commits/6e572f40260481284f6c7f44e814844d64f7f561
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentalk-obelisk/package.nix | 60 ++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/op/opentalk-obelisk/package.nix

diff --git a/pkgs/by-name/op/opentalk-obelisk/package.nix b/pkgs/by-name/op/opentalk-obelisk/package.nix
new file mode 100644
index 000000000000..a5ffa433d2f0
--- /dev/null
+++ b/pkgs/by-name/op/opentalk-obelisk/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  openssl,
+  livekit-libwebrtc,
+  versionCheckHook,
+  opentalk-controller,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opentalk-obelisk";
+  version = "0.19.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.opencode.de";
+    owner = "opentalk";
+    repo = "obelisk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3TIqqBajc8LAzJ7G9vZU3Jwpa17ll0fWr66xXb03Tjw=";
+  };
+
+  cargoHash = "sha256-aCpGwrHmkkJm5wJfWBn/hmqddIkmKLkRhemoP6qNIjQ=";
+
+  postPatch = ''
+    # Dynamically link WebRTC instead of static
+    substituteInPlace $cargoDepsCopy/webrtc-sys-*/build.rs \
+      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
+  '';
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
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
+    description = "SIP bridge for the OpenTalk conference system";
+    homepage = "https://gitlab.opencode.de/opentalk/obelisk";
+    changelog = "https://gitlab.opencode.de/opentalk/obelisk/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+    mainProgram = "opentalk-obelisk";
+  };
+})
