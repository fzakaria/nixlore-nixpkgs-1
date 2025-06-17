From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trzsz-ssh: init at 0.1.22
Date: Tue, 17 Jun 2025 12:05:11 +0000
Message-ID: <417517.patch.de5e0637d544@nixpkgs.nixlore.dev>
In-Reply-To: <417517@nixpkgs.nixlore.dev>
References: <417517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417517/commits/de5e0637d544508d9ccfe5c1ef3094fddc9d64fd
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/tr/trzsz-ssh/package.nix

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
new file mode 100644
index 000000000000..dd97c6bc76fb
--- /dev/null
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "trzsz-ssh";
+  version = "0.1.22";
+
+  src = fetchFromGitHub {
+    owner = "trzsz";
+    repo = "trzsz-ssh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VvPdWRP+lrhho+Bk5rT9pktEvKe01512WoDfAu5d868=";
+  };
+
+  vendorHash = "sha256-EllXxDyWI4Dy5E6KnzYFxuYDQcdk9+01v5svpARZU44=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SSH client designed as a drop-in replacement for the openssh client";
+    homepage = "https://github.com/trzsz/trzsz-ssh";
+    changelog = "https://github.com/trzsz/trzsz-ssh/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rewine ];
+    mainProgram = "trzsz-ssh";
+  };
+})
