From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-pomodoro-watcher: init at 0-unstable-2023-12-20
Date: Mon, 18 Nov 2024 13:25:56 +0000
Message-ID: <356954.patch.c5c3bde2fb30@nixpkgs.nixlore.dev>
In-Reply-To: <356954@nixpkgs.nixlore.dev>
References: <356954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356954/commits/c5c3bde2fb304a2a0ca1094251c4d0a19edeb7dc
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-pomodoro-watcher/package.nix     | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-pomodoro-watcher/package.nix

diff --git a/pkgs/by-name/gn/gnome-pomodoro-watcher/package.nix b/pkgs/by-name/gn/gnome-pomodoro-watcher/package.nix
new file mode 100644
index 000000000000..48d4fea990ef
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-pomodoro-watcher/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "gnome-pomodoro-watcher";
+  version = "0-unstable-2023-12-20";
+
+  src = fetchFromGitHub {
+    owner = "sei40kr";
+    repo = "gnome-pomodoro-watcher";
+    rev = "7c1443d470c9a6bfc07fd9d26a138f136de96515";
+    hash = "sha256-VQjjLK2gnxbf7CzRjNrS/562fBGVAFMTxj6F71hOXrU=";
+  };
+
+  cargoHash = "sha256-P7hrSTb8XE/rCAGflbZwrqpQGxWnXFREqXSmZmIMAGU=";
+
+  meta = with lib; {
+    description = "Helper tool to watch GNOME Pomodoro timer";
+    homepage = "https://github.com/sei40kr/gnome-pomodoro-watcher";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sei40kr ];
+    mainProgram = "gnome-pomodoro-watcher";
+  };
+}
