From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emcee: init at 0.4.5
Date: Tue, 01 Apr 2025 05:26:19 +0000
Message-ID: <395075.patch.3d7faf716eb2@nixpkgs.nixlore.dev>
In-Reply-To: <395075@nixpkgs.nixlore.dev>
References: <395075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395075/commits/3d7faf716eb287331d66d9777d7a9f42afb923c5
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emcee: update
---
 pkgs/by-name/em/emcee/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/em/emcee/package.nix

diff --git a/pkgs/by-name/em/emcee/package.nix b/pkgs/by-name/em/emcee/package.nix
new file mode 100644
index 000000000000..835409bb6a5f
--- /dev/null
+++ b/pkgs/by-name/em/emcee/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "emcee";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    owner = "loopwork-ai";
+    repo = "emcee";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qiH9Om1ChuMpU3CFQkOdJj1uITSI7hojRtXkRF9GSC0=";
+  };
+
+  vendorHash = "sha256-TU6Z06b+ZkiaK2ArNKIhHMwBludThpSo4RLZO/sirK4=";
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Connect agents to APIs";
+    longDescription = ''
+      emcee is a tool that provides a Model Context Protocol (MCP) server
+      for any web application with an OpenAPI specification.
+      You can use emcee to connect Claude Desktop
+      and other apps to external tools and data services, similar to ChatGPT plugins.
+    '';
+    homepage = "https://github.com/loopwork-ai/emcee";
+    changelog = "https://github.com/loopwork-ai/emcee/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "emcee";
+  };
+})
