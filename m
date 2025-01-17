From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tmx2lua: init at 1.0.1
Date: Fri, 17 Jan 2025 11:03:02 +0000
Message-ID: <374513.patch.54224cf56a75@nixpkgs.nixlore.dev>
In-Reply-To: <374513@nixpkgs.nixlore.dev>
References: <374513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374513/commits/54224cf56a75e36551e7564e8e4c94c6d4ddf09f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmx2lua/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmx2lua/package.nix

diff --git a/pkgs/by-name/tm/tmx2lua/package.nix b/pkgs/by-name/tm/tmx2lua/package.nix
new file mode 100644
index 000000000000..cf73eeff6eae
--- /dev/null
+++ b/pkgs/by-name/tm/tmx2lua/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "tmx2lua";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "hawkthorne";
+    repo = "tmx2lua";
+    tag = "v${version}";
+    hash = "sha256-vORmsr1hcdPzZYZZJ9GTOJ5B/fT2sp47Kc1dzbgDW9M=";
+  };
+
+  vendorHash = "sha256-Vfr5/lhpb+Qdhi4Z/yCbUUyd5DvI3z8UfUfxx+975iQ=";
+
+  meta = {
+    description = "Convert TMX files to Lua for LÖVE";
+    homepage = "https://github.com/hawkthorne/tmx2lua";
+    changelog = "https://github.com/hawkthorne/tmx2lua/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "tmx2lua";
+  };
+}
