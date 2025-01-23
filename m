From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonpalace: init at 0.12.0
Date: Thu, 23 Jan 2025 12:29:06 +0000
Message-ID: <376098.patch.b789945ddb4c@nixpkgs.nixlore.dev>
In-Reply-To: <376098@nixpkgs.nixlore.dev>
References: <376098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376098/commits/b789945ddb4c50a3064c852ed2d9b0b8c075732d
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonpalace/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mo/moonpalace/package.nix

diff --git a/pkgs/by-name/mo/moonpalace/package.nix b/pkgs/by-name/mo/moonpalace/package.nix
new file mode 100644
index 000000000000..a317b5bc3b29
--- /dev/null
+++ b/pkgs/by-name/mo/moonpalace/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  testers,
+  nix-update-script,
+  moonpalace,
+}:
+buildGoModule rec {
+  pname = "moonpalace";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "MoonshotAI";
+    repo = "moonpalace";
+    tag = "v${version}";
+    hash = "sha256-30ibs49srFwTsnjbtvLUNQ79yA/vZJdlHQZ8ERi5lls=";
+  };
+  vendorHash = "sha256-e5G+28cgUJvUpS1CX/Tinn3gDK8fNEcJi8uv9xMR+5o=";
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = moonpalace;
+      version = "v${moonpalace.version}";
+      command = "HOME=$(mktemp -d) moonpalace --version";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "An API debugging tool provided by Moonshot AI";
+    homepage = "https://github.com/MoonshotAI/moonpalace";
+    changelog = "https://github.com/MoonshotAI/moonpalace/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "moonpalace";
+  };
+}
