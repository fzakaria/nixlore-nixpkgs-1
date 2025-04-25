From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] analyzeMFT: init at 3.0.7.1
Date: Fri, 25 Apr 2025 21:30:04 +0000
Message-ID: <401893.patch.ea5e74a5179b@nixpkgs.nixlore.dev>
In-Reply-To: <401893@nixpkgs.nixlore.dev>
References: <401893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401893/commits/ea5e74a5179b5e506d38fa581b330079f2b58d1b
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/analyzeMFT/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/an/analyzeMFT/package.nix

diff --git a/pkgs/by-name/an/analyzeMFT/package.nix b/pkgs/by-name/an/analyzeMFT/package.nix
new file mode 100644
index 000000000000..2bea227e4964
--- /dev/null
+++ b/pkgs/by-name/an/analyzeMFT/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "analyzeMFT";
+  version = "3.0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "rowingdude";
+    repo = "analyzeMFT";
+    tag = "v${version}";
+    hash = "sha256-tPGLV+hzNf76sra21TB6AqkhjZIc9w5l1yLEdfE9vE4=";
+  };
+
+  meta = {
+    description = "Tool to parse the MFT file from an NTFS filesystem";
+    homepage = "https://github.com/rowingdude/analyzeMFT";
+    changelog = "https://github.com/rowingdude/analyzeMFT/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "analyzeMFT";
+  };
+}
