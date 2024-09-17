From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ktor-cli: init at 0.2.0
Date: Tue, 17 Sep 2024 18:31:21 +0000
Message-ID: <342601.patch.72b9344105e6@nixpkgs.nixlore.dev>
In-Reply-To: <342601@nixpkgs.nixlore.dev>
References: <342601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342601/commits/72b9344105e63b760de66e2cd6d6c6b3073ac6a0
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktor-cli/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/kt/ktor-cli/package.nix

diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
new file mode 100644
index 000000000000..c11f229c7c21
--- /dev/null
+++ b/pkgs/by-name/kt/ktor-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "ktor-cli";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ktorio";
+    repo = "ktor-cli";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Q2k5U7lP3kyQu0l4qU1jdq6j0SZ97ZFJF4gAneQ2ess=";
+  };
+
+  subPackages = "cmd/ktor";
+
+  vendorHash = "sha256-gu/tuQPScSN0qsNd3fz/tz1ck6OGj/lupnNd/xLJxmk=";
+
+  ldflags = [
+    "-X main.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Command-line tool for creating Ktor projects";
+    homepage = "https://github.com/ktorio/ktor-cli";
+    changelog = "https://github.com/ktorio/ktor-cli/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nartsiss ];
+    mainProgram = "ktor";
+  };
+}
