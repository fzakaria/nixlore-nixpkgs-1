From: "Ashish Kumar" <143941235+ashish0kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mufetch: init at 0.1.1
Date: Tue, 01 Jul 2025 08:23:50 +0000
Message-ID: <421425.patch.327ec54b4839@nixpkgs.nixlore.dev>
In-Reply-To: <421425@nixpkgs.nixlore.dev>
References: <421425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421425/commits/327ec54b4839a43664078d880221db853aa027ca
X-GitHub-Login: ashish0kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mufetch/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/mu/mufetch/package.nix

diff --git a/pkgs/by-name/mu/mufetch/package.nix b/pkgs/by-name/mu/mufetch/package.nix
new file mode 100644
index 000000000000..c8f3743684ac
--- /dev/null
+++ b/pkgs/by-name/mu/mufetch/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mufetch";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ashish0kumar";
+    repo = "mufetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iYqLfxJDh0k4tCYfEP40sf3oFLtkvThsJ7ub9KThDNE=";
+  };
+
+  vendorHash = "sha256-aXSNM6z/U+2t0aGtr5MIjTb7huAQY/yRf6Oc1udLJYI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ashish0kumar/mufetch/cmd.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/ashish0kumar/mufetch/releases/tag/v${finalAttrs.version}";
+    description = "Neofetch-style CLI for music metadata with album art display";
+    homepage = "https://github.com/ashish0kumar/mufetch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ashish0kumar ];
+    mainProgram = "mufetch";
+    platforms = lib.platforms.unix;
+  };
+})
