From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-search-tv: init at 1.0.0
Date: Thu, 30 Jan 2025 23:17:41 +0000
Message-ID: <378152.patch.9c025ba13dd5@nixpkgs.nixlore.dev>
In-Reply-To: <378152@nixpkgs.nixlore.dev>
References: <378152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378152/commits/9c025ba13dd54caaa1bee473923efa60a3f37096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-search-tv/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-search-tv/package.nix

diff --git a/pkgs/by-name/ni/nix-search-tv/package.nix b/pkgs/by-name/ni/nix-search-tv/package.nix
new file mode 100644
index 000000000000..a1e4c7299c4f
--- /dev/null
+++ b/pkgs/by-name/ni/nix-search-tv/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "nix-search-tv";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "3timeslazy";
+    repo = "nix-search-tv";
+    tag = "v${version}";
+    hash = "sha256-SKLvN67GHLHGj0bUYdFutiLzRVCCtxNokWP0z3Za9UU=";
+  };
+
+  vendorHash = "sha256-uzNDhkovlXx0tIgSJ3E08d0TNmktSrlOOe8Iwi4ZfmU=";
+
+  subPackages = [ "cmd/nix-search-tv" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Nixpkgs channel for television";
+    homepage = "https://github.com/3timeslazy/nix-search-tv";
+    changelog = "https://github.com/3timeslazy/nix-search-tv/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "nix-search-tv";
+  };
+}
