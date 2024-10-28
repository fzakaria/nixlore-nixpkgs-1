From: "whtsht" <whiteshirt0079@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ecsk: init at 0.9.3 Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
Date: Mon, 28 Oct 2024 14:00:42 +0000
Message-ID: <351894.patch.bca5688b013f@nixpkgs.nixlore.dev>
In-Reply-To: <351894@nixpkgs.nixlore.dev>
References: <351894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351894/commits/bca5688b013f19d8f3fa73979d0cd2039070863c
X-GitHub-Login: whtsht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecsk/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ec/ecsk/package.nix

diff --git a/pkgs/by-name/ec/ecsk/package.nix b/pkgs/by-name/ec/ecsk/package.nix
new file mode 100644
index 000000000000..5a38c1d025ff
--- /dev/null
+++ b/pkgs/by-name/ec/ecsk/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  fetchgit,
+}:
+
+buildGoModule rec {
+  pname = "ecsk";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "yukiarrr";
+    repo = "ecsk";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1nrV7NslOIXQDHsc7c5YfaWhoJ8kfkEQseoVVeENrHM=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-Eyqpc7GyG/7u/I4tStADQikxcbIatjeAJN9wUDgzdFY=";
+
+  subPackages = [ "cmd/ecsk" ];
+
+  meta = {
+    description = "Interactively call Amazon ECS APIs, copy files between ECS and local, and view logs";
+    license = lib.licenses.mit;
+    mainProgram = "ecsk";
+    homepage = "https://github.com/yukiarrr/ecsk";
+    maintainers = with lib.maintainers; [ whtsht ];
+  };
+}
