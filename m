From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inori: init at 0.2.2
Date: Tue, 07 Jan 2025 11:44:07 +0000
Message-ID: <371762.patch.4882bd152bbc@nixpkgs.nixlore.dev>
In-Reply-To: <371762@nixpkgs.nixlore.dev>
References: <371762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371762/commits/4882bd152bbcc79a4f42e4f2197ac77dd40e610a
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inori/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/in/inori/package.nix

diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
new file mode 100644
index 000000000000..b7d7d87bf482
--- /dev/null
+++ b/pkgs/by-name/in/inori/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "inori";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "eshrh";
+    repo = "inori";
+    tag = "v${version}";
+    hash = "sha256-yd1kIlPepVbeTEFzjxTDWEh8o4m6dh/ya9GitqYHHT8=";
+  };
+
+  cargoHash = "sha256-mmzJXIl0wfcyEaYc2wZfA22ZEbTQXG5LVqxEQ4+x76M=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Client for the Music Player Daemon (MPD)";
+    homepage = "https://github.com/eshrh/inori";
+    changelog = "https://github.com/eshrh/inori/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = "inori";
+    maintainers = with lib.maintainers; [
+      stephen-huan
+      esrh
+    ];
+  };
+}
