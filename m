From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luci-go: init at 0-unstable-2024-10-31
Date: Thu, 05 Dec 2024 08:46:26 +0000
Message-ID: <362006.patch.4e62d6fd5a9f@nixpkgs.nixlore.dev>
In-Reply-To: <362006@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006/commits/4e62d6fd5a9fd7a5de534f9d5aa2b122efa48c86
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luci-go/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/lu/luci-go/package.nix

diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
new file mode 100644
index 000000000000..b48f09c251ea
--- /dev/null
+++ b/pkgs/by-name/lu/luci-go/package.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  fetchFromGitiles,
+  lib,
+}:
+let
+  commit = "500493c154652d6986a34b341e98df244ae1ad0d";
+  git-repo = "https://chromium.googlesource.com/infra/luci/luci-go";
+in
+buildGoModule {
+  pname = "luci-go";
+  version = "0-unstable-2024-10-31";
+
+  src = fetchFromGitiles {
+    url = git-repo;
+    rev = commit;
+    hash = "sha256-HP4Aizt5FJA3IAlqs7gylw8/xUbBwsmReGaR8jIkmrk=";
+  };
+
+  vendorHash = "sha256-FMqbEls6MivPeReZTADrfcAvxo8o0Gy7bq9xG6WN38k=";
+
+  checkFlags =
+    let
+      skippedTests = [
+        # require network access
+        "TestDownloadInputs"
+        "TestInstallCipd"
+        "TestIsLocalAddr"
+        "TestGenerateSignedURL"
+
+        # require filesystem access
+        "TestPythonBasic"
+        "TestPythonFromPath"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "LUCI services and tools in Go";
+    longDescription = ''
+      LUCI services and tools in Go. This is part of Chromium infra and
+      provides facilities useful for packaging software from the Chromium
+      ecosystem.
+    '';
+    homepage = "${git-repo}/";
+    changelog = "${git-repo}/+log?s=${commit}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gm6k ];
+  };
+}
