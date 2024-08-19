From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ayano: init at 0.0.10
Date: Mon, 19 Aug 2024 21:02:42 +0000
Message-ID: <335919.patch.53c6ad307287@nixpkgs.nixlore.dev>
In-Reply-To: <335919@nixpkgs.nixlore.dev>
References: <335919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335919/commits/53c6ad307287934d4b13a10ef6b8b850bfca361f
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayano/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ay/ayano/package.nix

diff --git a/pkgs/by-name/ay/ayano/package.nix b/pkgs/by-name/ay/ayano/package.nix
new file mode 100644
index 000000000000..dff953397b6a
--- /dev/null
+++ b/pkgs/by-name/ay/ayano/package.nix
@@ -0,0 +1,26 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule rec {
+  pname = "ayano";
+  version = "0.0.10";
+  src = fetchFromGitHub {
+    owner = "taoky";
+    repo = "ayano";
+    rev = "v${version}";
+    sha256 = "sha256-d34Fhhk/qKsV6LDQ8VjssrH6u9lCpVE4+JLyBO7rXQA=";
+  };
+  vendorHash = "sha256-4X5hUc8MC3nncAt/2x3XRbcu3esVzGKHI4WesBwZfbM=";
+
+  meta = {
+    description = "Follow nginx log, and find out bad guys!";
+    homepage = "https://github.com/taoky/ayano";
+    license = "MIT";
+    maintainers = with lib.maintainers; [
+      taoky
+      undefined-moe
+    ];
+  };
+}
