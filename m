From: "Ben Chand" <BenChand1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbld: init at 0.44.1
Date: Mon, 23 Sep 2024 20:46:40 +0000
Message-ID: <344057.patch.eeaae0fe8aad@nixpkgs.nixlore.dev>
In-Reply-To: <344057@nixpkgs.nixlore.dev>
References: <344057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344057/commits/eeaae0fe8aad1a75cb0fd067db423951449a0bd9
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/kb/kbld/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/kb/kbld/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/kb/kbld/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/kb/kbld/package.nix

diff --git a/pkgs/by-name/kb/kbld/package.nix b/pkgs/by-name/kb/kbld/package.nix
new file mode 100644
index 000000000000..6b2a7f996989
--- /dev/null
+++ b/pkgs/by-name/kb/kbld/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "kbld";
+  version = "0.44.1";
+
+  src = fetchFromGitHub {
+    owner = "carvel-dev";
+    repo = "kbld";
+    rev = "v${version}";
+    hash = "sha256-sEzCA32r3nSY1hT1r4EPPWsF9Kgn0rXnaAKlatFjZIo=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/kbld" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-X=carvel.dev/kbld/pkg/kbld/version.Version=${version}"
+  ];
+
+  meta = {
+    description = "Seamlessly incorporates image building and image pushing into your development and deployment workflows";
+    homepage = "https://carvel.dev/kbld/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benchand ];
+    mainProgram = "kbld";
+  };
+}
