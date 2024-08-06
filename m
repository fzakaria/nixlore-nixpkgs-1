From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gh-i: init at 0.0.7
Date: Tue, 06 Aug 2024 17:10:41 +0000
Message-ID: <332765.patch.69cb995812d9@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765/commits/69cb995812d96731432bb047ed8e50e49c6c03ce
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gh/gh-i/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-i/package.nix

diff --git a/pkgs/by-name/gh/gh-i/package.nix b/pkgs/by-name/gh/gh-i/package.nix
new file mode 100644
index 000000000000..aa94719e4edb
--- /dev/null
+++ b/pkgs/by-name/gh/gh-i/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gh-i";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "gennaro-tedesco";
+    repo = "gh-i";
+    rev = "v${version}";
+    hash = "sha256-nVMWeXssSpfWsD20+qLvQp6Wlrp/DiVNLBR6qnvuD2M=";
+  };
+
+  vendorHash = "sha256-TSl+7N3W3BeW8UWxUdTv3cob2P7eLvO+80BLqcbhanQ=";
+
+  ldflags = [ "-s" ];
+
+  meta = with lib; {
+    description = "Search github issues interactively";
+    changelog = "https://github.com/gennaro-tedesco/gh-i/releases/tag/v${version}";
+    homepage = "https://github.com/gennaro-tedesco/gh-i";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ phanirithvij ];
+    mainProgram = "gh-i";
+  };
+}
