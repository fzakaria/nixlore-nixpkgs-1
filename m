From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjournal: init at 0.4.0
Date: Fri, 06 Dec 2024 19:27:52 +0000
Message-ID: <362539.patch.96df5142416c@nixpkgs.nixlore.dev>
In-Reply-To: <362539@nixpkgs.nixlore.dev>
References: <362539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362539/commits/96df5142416ca89bda7cf75a8b6ef68ea9403f13
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjournal/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/la/lazyjournal/package.nix

diff --git a/pkgs/by-name/la/lazyjournal/package.nix b/pkgs/by-name/la/lazyjournal/package.nix
new file mode 100644
index 000000000000..6abbef38687b
--- /dev/null
+++ b/pkgs/by-name/la/lazyjournal/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+let
+  version = "0.4.0";
+in
+buildGoModule {
+  pname = "lazyjournal";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Lifailon";
+    repo = "lazyjournal";
+    tag = version;
+    hash = "sha256-Ce5xodkWgMMRRqsKLZNt0cNspsUFXTHQHXmQbphOS2w=";
+  };
+
+  vendorHash = "sha256-jh99+zlhr4ogig4Z2FFO6SZ2qTBkOUuiXo5iNk0VTi0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for journalctl, file system logs, as well as Docker and Podman containers";
+    homepage = "https://github.com/Lifailon/lazyjournal";
+    license = with lib.licenses; [ mit ];
+    platforms = with lib.platforms; unix ++ windows;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "lazyjournal";
+  };
+}
