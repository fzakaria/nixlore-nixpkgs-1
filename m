From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omdd: init at 2.1.1
Date: Sun, 22 Jun 2025 11:26:39 +0000
Message-ID: <418967.patch.00eef9d214c4@nixpkgs.nixlore.dev>
In-Reply-To: <418967@nixpkgs.nixlore.dev>
References: <418967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418967/commits/00eef9d214c4b8808cd52e7420b088fa8408ffe0
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omdd/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/om/omdd/package.nix

diff --git a/pkgs/by-name/om/omdd/package.nix b/pkgs/by-name/om/omdd/package.nix
new file mode 100644
index 000000000000..b8cd4086c379
--- /dev/null
+++ b/pkgs/by-name/om/omdd/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "omdd";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "amirrezaDev1378";
+    repo = "ollama-model-direct-download";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kEDI22af9+xSpwWouuR+KA/vofbOj5E0BDubjzRbwh0=";
+  };
+
+  vendorHash = null;
+
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/omdd
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/amirrezaDev1378/ollama-model-direct-download/releases/tag/v${finalAttrs.version}";
+    description = " Ollama model direct link generator and installer";
+    homepage = "https://github.com/amirrezaDev1378/ollama-model-direct-download";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ners ];
+    mainProgram = "omdd";
+  };
+})
