From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osc: init at 0.4.3
Date: Sun, 27 Oct 2024 09:06:11 +0000
Message-ID: <351602.patch.137d99173913@nixpkgs.nixlore.dev>
In-Reply-To: <351602@nixpkgs.nixlore.dev>
References: <351602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351602/commits/137d9917391335a2df3961b3a95842ed1e05013a
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osc/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/os/osc/package.nix

diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
new file mode 100644
index 000000000000..6640e8a945c6
--- /dev/null
+++ b/pkgs/by-name/os/osc/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "osc";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "theimpostor";
+    repo = "osc";
+    rev = "v${version}";
+    hash = "sha256-KGB7mizex4RSkxlaeikS1BEzkNkLAlhSM7J7upbDxQI=";
+  };
+
+  vendorHash = "sha256-VEzVd1LViMtqhQaltvGuupEemV/2ewMuVYjGbKOi0iw=";
+
+  nativeBuildInputs =
+    [
+    ];
+
+  meta = with lib; {
+    description = "Access the system clipboard from anywhere using the ANSI OSC52 sequence";
+    homepage = "https://github.com/theimpostor/osc";
+    changelog = "https://github.com/theimpostor/osc/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ graham33 ];
+    mainProgram = "osc";
+  };
+}
