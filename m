From: "Jermeiah S" <owner@arouzing.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snips-sh: init at 0.4.0
Date: Fri, 13 Sep 2024 05:53:05 +0000
Message-ID: <341494.patch.62d918d66f03@nixpkgs.nixlore.dev>
In-Reply-To: <341494@nixpkgs.nixlore.dev>
References: <341494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341494/commits/62d918d66f03c3ee1707cafa62184a401bb1b87b
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snips-sh/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sn/snips-sh/package.nix

diff --git a/pkgs/by-name/sn/snips-sh/package.nix b/pkgs/by-name/sn/snips-sh/package.nix
new file mode 100644
index 000000000000..9d3ee7d58854
--- /dev/null
+++ b/pkgs/by-name/sn/snips-sh/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  sqlite,
+  libtensorflow,
+  withTensorflow ? false,
+}:
+buildGoModule rec {
+  pname = "snips-sh";
+  version = "0.4.0";
+  vendorHash = "sha256-u2f9aHUrfuM4ZsTWA955sCkgcGBFlNhEU2Qlq2C2Kso=";
+
+  src = fetchFromGitHub {
+    owner = "robherley";
+    repo = "snips.sh";
+    rev = "v${version}";
+    hash = "sha256-gfZFLlTFofYQ72rQjgB8g012vbxFjk8bLYTVJwZNgMs=";
+  };
+
+  tags = (lib.optional (!withTensorflow) "noguesser");
+
+  buildInputs = [ sqlite ] ++ (lib.optional withTensorflow libtensorflow);
+
+  meta = {
+    description = "passwordless, anonymous SSH-powered pastebin with a human-friendly TUI and web UI";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    homepage = "https://snips.sh";
+    maintainers = with lib.maintainers; [ jeremiahs ];
+    mainProgram = "snips.sh";
+  };
+}
