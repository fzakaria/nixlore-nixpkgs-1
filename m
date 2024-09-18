From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-parallel: init at 0.5.6
Date: Wed, 18 Sep 2024 20:11:05 +0000
Message-ID: <342875.patch.c18a1cb47edf@nixpkgs.nixlore.dev>
In-Reply-To: <342875@nixpkgs.nixlore.dev>
References: <342875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342875/commits/c18a1cb47edf3360024c75117a4829fedc55e899
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shenwei356/rush
---
 pkgs/by-name/ru/rush-parallel/package.nix | 33 +++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ru/rush-parallel/package.nix

diff --git a/pkgs/by-name/ru/rush-parallel/package.nix b/pkgs/by-name/ru/rush-parallel/package.nix
new file mode 100644
index 000000000000..930eab157eed
--- /dev/null
+++ b/pkgs/by-name/ru/rush-parallel/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "rush-parallel";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "shenwei356";
+    repo = "rush";
+    rev = "v${version}";
+    hash = "sha256-u3KGjZ5C8jDuAKE/dy4zR+EEFb35aJtj2YkwIb+kad4=";
+  };
+
+  vendorHash = "sha256-zCloMhjHNkPZHYX1e1nx072IYbWHFWam4Af0l0s8a6M=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "A cross-platform command-line tool for executing jobs in parallel";
+    homepage = "https://github.com/shenwei356/rush";
+    changelog = "https://github.com/shenwei356/rush/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kranzes ];
+    mainProgram = "rush-parallel";
+  };
+}
