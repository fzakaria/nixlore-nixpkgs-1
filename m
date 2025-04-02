From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24
Date: Wed, 02 Apr 2025 22:47:54 +0000
Message-ID: <395615.patch.cf662074dedc@nixpkgs.nixlore.dev>
In-Reply-To: <395615@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615/commits/cf662074dedcd9a17f46f3648f92a77bf35dabb7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix b/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix
new file mode 100644
index 000000000000..189b4991f19e
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage {
+  pname = "cosmic-ext-alternative-startup";
+  version = "0-unstable-2024-11-24";
+
+  src = fetchFromGitHub {
+    owner = "Drakulix";
+    repo = "cosmic-ext-alternative-startup";
+    rev = "8ceda00197c7ec0905cf1dccdc2d67d738e45417";
+    hash = "sha256-0kqn3hZ58uQMl39XXF94yQS1EWmGIK45/JFTAigg/3M=";
+  };
+
+  cargoHash = "sha256-DeMkAG2iINGden0Up013M9mWDN4QHrF+FXoNqpGB+mg=";
+
+  meta = {
+    description = "Alternative entry point for COSMIC session compositor IPC interface";
+    homepage = "https://github.com/Drakulix/cosmic-ext-alternative-startup";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-alternative-startup";
+    maintainers = [ lib.maintainers.HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+  };
+}
