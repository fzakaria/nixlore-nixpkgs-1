From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grip-grab: init at 0.6.7
Date: Sat, 05 Oct 2024 12:21:14 +0000
Message-ID: <346658.patch.c933df874ca0@nixpkgs.nixlore.dev>
In-Reply-To: <346658@nixpkgs.nixlore.dev>
References: <346658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346658/commits/c933df874ca07b89b9d0c6501dd895e181d8b8a3
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grip-grab/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/gr/grip-grab/package.nix

diff --git a/pkgs/by-name/gr/grip-grab/package.nix b/pkgs/by-name/gr/grip-grab/package.nix
new file mode 100644
index 000000000000..116dc3ba97b5
--- /dev/null
+++ b/pkgs/by-name/gr/grip-grab/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+let
+  pname = "grip-grab";
+  version = "0.6.7";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "alexpasmantier";
+    repo = "grip-grab";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-e7duLL4tjW+11jXUqU6sqoKTAPGkH81iDCfjtNcnd4I=";
+  };
+
+  cargoHash = "sha256-g7YdNNN6YJiW8sQa1KMj5evVbLPObRXrKM5HoG87Kxc=";
+
+  doCheck = false;
+
+  meta = {
+    description = "Fast, more lightweight ripgrep alternative for daily use cases";
+    homepage = "https://github.com/alexpasmantier/grip-grab";
+    changelog = "https://github.com/alexpasmantier/grip-grab/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "gg";
+  };
+}
