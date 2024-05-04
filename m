From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackblur-go: init at 1.1.0
Date: Sat, 04 May 2024 21:27:21 +0000
Message-ID: <309117.patch.c824630f080e@nixpkgs.nixlore.dev>
In-Reply-To: <309117@nixpkgs.nixlore.dev>
References: <309117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309117/commits/c824630f080e5faaa7b45ba1893dfe12d5a1d3a1
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackblur-go/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/st/stackblur-go/package.nix

diff --git a/pkgs/by-name/st/stackblur-go/package.nix b/pkgs/by-name/st/stackblur-go/package.nix
new file mode 100644
index 000000000000..eb97f4d51304
--- /dev/null
+++ b/pkgs/by-name/st/stackblur-go/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "stackblur-go";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "esimov";
+    repo = "stackblur-go";
+    rev = "v${version}";
+    hash = "sha256-y1Fov81mholhz+bLRYl+G7jhzcsFS5TUjQ3SUntD8E0=";
+  };
+
+  vendorHash = null;
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/stackblur
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Fast, almost Gaussian Blur implementation in Go";
+    homepage = "https://github.com/esimov/stackblur-go";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sodiboo ];
+    mainProgram = "stackblur";
+  };
+}
