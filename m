From: "Hannah Izzie Gesser" <hannah@totient.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deppa: init at 1.2
Date: Tue, 17 Jun 2025 00:55:30 +0000
Message-ID: <417396.patch.3a143b4927c0@nixpkgs.nixlore.dev>
In-Reply-To: <417396@nixpkgs.nixlore.dev>
References: <417396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417396/commits/3a143b4927c062ff3c2099f33b9cf59588be9317
X-GitHub-Login: 497a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deppa/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/de/deppa/package.nix

diff --git a/pkgs/by-name/de/deppa/package.nix b/pkgs/by-name/de/deppa/package.nix
new file mode 100644
index 000000000000..ff2874368b14
--- /dev/null
+++ b/pkgs/by-name/de/deppa/package.nix
@@ -0,0 +1,44 @@
+{
+  buildGoModule,
+  fetchFromGitea,
+  installShellFiles,
+  lib,
+  ...
+}:
+buildGoModule {
+  pname = "deppa";
+  version = "1.2";
+
+  src = fetchFromGitea {
+    domain = "git.linfan.moe";
+    owner = "chiyokolinux";
+    repo = "deppa";
+    rev = "56827d62a6c5734b4aa16d4d4871a8ccc6172b54";
+    hash = "sha256-inpFeQR2cZTIZidGPn2sZptvWnZAIrT3/Z1jZZAgMHE=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  prePatch = ''
+    cat <<EOF > go.mod
+    module linfan.moe/deppa
+    go 1.24.0
+    EOF
+  '';
+
+  postInstall = ''
+    installManPage deppa.8
+  '';
+
+  vendorHash = null;
+
+  meta = {
+    description = "Server implementation of the internet gopher protocol";
+    homepage = "https://git.linfan.moe/chiyokolinux/deppa";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ void ];
+  };
+}
