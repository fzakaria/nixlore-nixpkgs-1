From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffnav: init at 0.2.8
Date: Mon, 30 Sep 2024 19:40:44 +0000
Message-ID: <345587.patch.8a8912c1b780@nixpkgs.nixlore.dev>
In-Reply-To: <345587@nixpkgs.nixlore.dev>
References: <345587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345587/commits/8a8912c1b780d45646c12e0b1c89913d37368ffa
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffnav/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/di/diffnav/package.nix

diff --git a/pkgs/by-name/di/diffnav/package.nix b/pkgs/by-name/di/diffnav/package.nix
new file mode 100644
index 000000000000..807dffc8486b
--- /dev/null
+++ b/pkgs/by-name/di/diffnav/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  makeBinaryWrapper,
+  delta,
+}:
+
+buildGoModule rec {
+  pname = "diffnav";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "dlvhdr";
+    repo = "diffnav";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xZAi/Ky1RjOxjhQKHvozaPTqDPcrGfhMemGWzi7WyW4=";
+  };
+
+  vendorHash = "sha256-2JjQF+fwl8+Xoq9T3jCvngRAOa3935zpi9qbF4w4hEI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  postInstall = ''
+    wrapProgram $out/bin/diffnav \
+      --prefix PATH : ${lib.makeBinPath [ delta ]}
+  '';
+
+  meta = {
+    changelog = "https://github.com/dlvhdr/diffnav/releases/tag/${src.rev}";
+    description = "Git diff pager based on delta but with a file tree, à la GitHub";
+    homepage = "https://github.com/dlvhdr/diffnav";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amesgen ];
+    mainProgram = "diffnav";
+  };
+}
