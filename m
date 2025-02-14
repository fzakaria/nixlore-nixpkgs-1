From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bucketloot: init at 2.0
Date: Fri, 14 Feb 2025 00:15:53 +0000
Message-ID: <381907.patch.ce6ab0d7e104@nixpkgs.nixlore.dev>
In-Reply-To: <381907@nixpkgs.nixlore.dev>
References: <381907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381907/commits/ce6ab0d7e1041b37a44c18d23a7423834c891d6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automated S3-compatible bucket inspector

https://github.com/redhuntlabs/BucketLoot
---
 pkgs/by-name/bu/bucketloot/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bu/bucketloot/package.nix

diff --git a/pkgs/by-name/bu/bucketloot/package.nix b/pkgs/by-name/bu/bucketloot/package.nix
new file mode 100644
index 000000000000..4ad221f10cf0
--- /dev/null
+++ b/pkgs/by-name/bu/bucketloot/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "bucketloot";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "redhuntlabs";
+    repo = "BucketLoot";
+    tag = "v${version}";
+    hash = "sha256-4nH2OpRgFJFi7PqxQgQbUM7gCh8XHWZ6M4LHlVRkywM=";
+  };
+
+  vendorHash = "sha256-4lAi6Rz3d98NT4Omqjbs8xnrmCCzY24oVddUneegN0A=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Automated S3-compatible bucket inspector";
+    homepage = "https://github.com/redhuntlabs/BucketLoot";
+    changelog = "https://github.com/redhuntlabs/BucketLoot/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "bucketloot";
+  };
+}
