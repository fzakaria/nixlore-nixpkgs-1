From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cast-text: init at 0.1.3
Date: Thu, 03 Oct 2024 15:27:58 +0000
Message-ID: <346190.patch.e1013e8e8c57@nixpkgs.nixlore.dev>
In-Reply-To: <346190@nixpkgs.nixlore.dev>
References: <346190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346190/commits/e1013e8e8c5707e42151eb5930fdf6e5d854aa46
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cast-text/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ca/cast-text/package.nix

diff --git a/pkgs/by-name/ca/cast-text/package.nix b/pkgs/by-name/ca/cast-text/package.nix
new file mode 100644
index 000000000000..caeb524af94e
--- /dev/null
+++ b/pkgs/by-name/ca/cast-text/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  gitUpdater,
+}:
+let
+  pname = "cast-text";
+  version = "0.1.3";
+  src = fetchFromGitHub {
+    owner = "piqoni";
+    repo = "cast-text";
+    rev = "v${version}";
+    hash = "sha256-PU0haunPF2iAHehRT76wHXsdv5oWiBH7xVJUkQbr4QU=";
+  };
+in
+buildGoModule {
+  inherit pname version src;
+
+  vendorHash = "sha256-rTrV8qzGHNNC8wTLJVerOHwFjjCGQmVuHOnBJxuYMAk=";
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Zero latency, easy-to-use full-text news terminal reader";
+    homepage = "https://github.com/piqoni/cast-text";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = lib.platforms.all;
+  };
+}
