From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbrr: init at 1.11.0
Date: Fri, 16 May 2025 18:09:59 +0000
Message-ID: <407691.patch.2c83accecfa8@nixpkgs.nixlore.dev>
In-Reply-To: <407691@nixpkgs.nixlore.dev>
References: <407691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407691/commits/2c83accecfa81f56e9afa9e815241711d8ea4e6a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkbrr/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkbrr/package.nix

diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
new file mode 100644
index 000000000000..05d1ab72b352
--- /dev/null
+++ b/pkgs/by-name/mk/mkbrr/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mkbrr";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "autobrr";
+    repo = "mkbrr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NTkZKGoJqy7+f8dIIgLVRUQziD8QkcmoV2jEukXCqmM=";
+  };
+
+  vendorHash = "sha256-iczdGnJS70Ze5eZ2gnL511Ecy6Qjp+i4I749eIroRCM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+    "-X main.buildTime=unknown"
+  ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Tool to create, modify and inspect torrent files";
+    homepage = "https://github.com/autobrr/mkbrr";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ambroisie ];
+    mainProgram = "mkbrr";
+  };
+})
