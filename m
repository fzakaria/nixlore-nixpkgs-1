From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmate: init at 0.3.1
Date: Tue, 17 Jun 2025 08:30:22 +0000
Message-ID: <417473.patch.bca445dd9f00@nixpkgs.nixlore.dev>
In-Reply-To: <417473@nixpkgs.nixlore.dev>
References: <417473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417473/commits/bca445dd9f00912abc779cb37f849264e8ef6ac8
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmate/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/zm/zmate/package.nix

diff --git a/pkgs/by-name/zm/zmate/package.nix b/pkgs/by-name/zm/zmate/package.nix
new file mode 100644
index 000000000000..1f0d98e49a49
--- /dev/null
+++ b/pkgs/by-name/zm/zmate/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  zellij,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "zmate";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "ziinaio";
+    repo = "zmate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7RDcRu41zyYIEwQ3wghesTbGAp6sqe44/sFZTzMqpNA=";
+  };
+
+  vendorHash = "sha256-o4RQ2feBP/qt7iv8jUb1zyHJzurjqh+dW3W5qjEuO1o=";
+
+  nativeBuildInputs = [ makeWrapper ];
+  postFixup = ''
+    wrapProgram $out/bin/zmate \
+      --suffix PATH ":" ${
+        lib.makeBinPath [
+          zellij
+        ]
+      }
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Instant terminal sharing using Zellij";
+    mainProgram = "zmate";
+    homepage = "https://github.com/ziinaio/zmate";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lykos153 ];
+  };
+})
