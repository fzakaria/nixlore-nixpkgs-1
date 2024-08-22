From: "Assil Ksiksi" <assil@ksiksi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] compose2nix: init at 0.2.1
Date: Thu, 22 Aug 2024 10:51:35 +0000
Message-ID: <336519.patch.338c5fd1f1e5@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/338c5fd1f1e5395d911658321ae2765fc27bf490
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compose2nix/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/co/compose2nix/package.nix

diff --git a/pkgs/by-name/co/compose2nix/package.nix b/pkgs/by-name/co/compose2nix/package.nix
new file mode 100644
index 000000000000..3b39daed89be
--- /dev/null
+++ b/pkgs/by-name/co/compose2nix/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  compose2nix,
+}:
+
+buildGoModule rec {
+  pname = "compose2nix";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "aksiksi";
+    repo = "compose2nix";
+    rev = "v${version}";
+    hash = "sha256-+rvjQzfh8lYdJEYwODaRS7fA7Tm/G2ONFvDa1kVG++8";
+  };
+
+  vendorHash = "sha256-5DTPG4FiSWguTmcVmys64Y1fXJHlSI/1qj1VEBJomNk=";
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = compose2nix;
+      version = "compose2nix v${version}";
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/aksiksi/compose2nix";
+    changelog = "https://github.com/aksiksi/compose2nix/releases/tag/${src.rev}";
+    description = "Generate a NixOS config from a Docker Compose project";
+    license = lib.licenses.mit;
+    mainProgram = "compose2nix";
+    maintainers = with lib.maintainers; [ aksiksi ];
+  };
+}
