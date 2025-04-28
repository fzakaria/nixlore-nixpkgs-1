From: "Martin Harvan" <martinhrvn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gosearch: init at 0-unstable-2024-04-28
Date: Mon, 28 Apr 2025 21:10:01 +0000
Message-ID: <402643.patch.500b8db5a635@nixpkgs.nixlore.dev>
In-Reply-To: <402643@nixpkgs.nixlore.dev>
References: <402643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402643/commits/500b8db5a6353dbbf59bd7a40eb595db54a931be
X-GitHub-Login: martinhrvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosearch/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/go/gosearch/package.nix

diff --git a/pkgs/by-name/go/gosearch/package.nix b/pkgs/by-name/go/gosearch/package.nix
new file mode 100644
index 000000000000..59917f4f1acf
--- /dev/null
+++ b/pkgs/by-name/go/gosearch/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gosearch";
+  version = "0-unstable-2024-04-28";
+
+  src = fetchFromGitHub {
+    owner = "ibnaleem";
+    repo = "gosearch";
+    rev = "b7add6092295081c89d2537767ded26e4f7d671c";
+    hash = "sha256-0J5khhztNA1fToNTQ9WT5DWvxZ5jEmyHcy/4Lti8ry8=";
+  };
+  subPackages = [ "." ];
+  vendorHash = "sha256-b7K9gs/M2XEUUan6LVkSZnEHq1vnztKmg5e6ncEVzr4=";
+  meta = {
+    description = "Efficient and reliable OSINT tool designed for uncovering digital footprints";
+    homepage = "https://github.com/ibnaleem/gosearch";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ martinhrvn ];
+    mainProgram = "gosearch";
+  };
+}
