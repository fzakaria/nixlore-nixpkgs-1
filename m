From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyncy: init at 0.2.0
Date: Mon, 02 Jun 2025 07:50:15 +0000
Message-ID: <413161.patch.2415427a3896@nixpkgs.nixlore.dev>
In-Reply-To: <413161@nixpkgs.nixlore.dev>
References: <413161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413161/commits/2415427a38964755cfae663724be8bece4c2ff35
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyncy/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsyncy/package.nix

diff --git a/pkgs/by-name/rs/rsyncy/package.nix b/pkgs/by-name/rs/rsyncy/package.nix
new file mode 100644
index 000000000000..131d894de0f5
--- /dev/null
+++ b/pkgs/by-name/rs/rsyncy/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  rsync,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "rsyncy";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "laktak";
+    repo = "rsyncy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sy0aMYT7xrBfXB3YxLGL49jKVnRpWo5k+3mjQNAOagU=";
+  };
+
+  vendorHash = "sha256-vexWkbUQdkWrDJVvu2T4z4hbiCANuW0qLNFNSiTmYtY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.appVersion=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/rsyncy \
+      --prefix PATH : "${lib.makeBinPath [ rsync ]}"
+  '';
+
+  meta = {
+    description = "Progress bar wrapper for rsync";
+    homepage = "https://github.com/laktak/rsyncy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marie ];
+    mainProgram = "rsyncy";
+  };
+})
