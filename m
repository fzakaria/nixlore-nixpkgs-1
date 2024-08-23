From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saucectl: init at 0.183.0
Date: Fri, 23 Aug 2024 09:50:49 +0000
Message-ID: <336737.patch.ce1776c9f26b@nixpkgs.nixlore.dev>
In-Reply-To: <336737@nixpkgs.nixlore.dev>
References: <336737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336737/commits/ce1776c9f26b3a23bb9d7b5c9d0cdd57785223ab
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saucectl/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sa/saucectl/package.nix

diff --git a/pkgs/by-name/sa/saucectl/package.nix b/pkgs/by-name/sa/saucectl/package.nix
new file mode 100644
index 000000000000..27e05a807c48
--- /dev/null
+++ b/pkgs/by-name/sa/saucectl/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  pname = "saucectl";
+  version = "0.183.0";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "saucelabs";
+    repo = "saucectl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-43X+GBm0pasSSwBB8Q2V8Vr2SjFInHaNMvUNVqD0/pI=";
+  };
+
+  ldflags = [
+    "-X github.com/saucelabs/saucectl/internal/version.Version=${version}"
+    "-X github.com/saucelabs/saucectl/internal/version.GitCommit=${version}"
+  ];
+
+  vendorHash = "sha256-SQveLJzicQSCBwfV3eZyXkArO1wLly1cCvol9PbeEV0=";
+
+  checkFlags = [ "-skip=^TestNewRequestWithContext$" ];
+
+  meta = {
+    description = "Command line interface for the Sauce Labs platform";
+    changelog = "https://github.com/saucelabs/saucectl/releases/tag/v${version}";
+    homepage = "https://github.com/saucelabs/saucectl";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "saucectl";
+  };
+}
