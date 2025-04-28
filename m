From: "George" <cococolanosugar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goframe-cli: init at 2.9.3
Date: Mon, 28 Apr 2025 03:25:47 +0000
Message-ID: <402425.patch.9313eeb1fd22@nixpkgs.nixlore.dev>
In-Reply-To: <402425@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425/commits/9313eeb1fd22023a905d599778106b9091306285
X-GitHub-Login: cococolanosugar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goframe-cli: init at 2.9.3

Update pkgs/by-name/go/goframe-cli/package.nix

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>

goframe-cli: init at 2.9.3

Merge branch 'NixOS:master' into feature/goframe-cli

goframe-cli: init at 2.9.3

Update pkgs/by-name/go/goframe-cli/package.nix

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>

goframe-gf: init at 2.9.3
---
 pkgs/by-name/go/goframe-gf/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/go/goframe-gf/package.nix

diff --git a/pkgs/by-name/go/goframe-gf/package.nix b/pkgs/by-name/go/goframe-gf/package.nix
new file mode 100644
index 000000000000..160893aeb2fc
--- /dev/null
+++ b/pkgs/by-name/go/goframe-gf/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+let
+  pname = "gf";
+  version = "2.9.3";
+
+  finalAttrs = {
+    inherit pname version;
+
+    src = fetchFromGitHub {
+      owner = "gogf";
+      repo = "gf";
+      tag = "cmd/gf/v${version}";
+      hash = "sha256-3mOnIBmIHdqiz3lBir/gjqhNBNHU95P+j21hnedZ+Ew=";
+    };
+
+    vendorHash = "sha256-Z0TC3IyK8BDq2ZF/B/3DI9f2mxkcHtbdtS6CguM/u7c=";
+
+    modRoot = "cmd/gf";
+    subPackages = [ "." ];
+
+    doCheck = true;
+
+    env = {
+      GOWORK = "off";
+    };
+
+    ldflags = [
+      "-s"
+      "-w"
+    ];
+
+    meta = {
+      description = "gf is a powerful CLI tool for building GoFrame application with convenience";
+      homepage = "https://goframe.org";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ cococolanosugar ];
+      mainProgram = "gf";
+    };
+  };
+in
+buildGoModule finalAttrs
