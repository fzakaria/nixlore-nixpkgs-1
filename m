From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-s: init at 0.0.8
Date: Tue, 21 May 2024 18:43:52 +0000
Message-ID: <313455.patch.96c623b70529@nixpkgs.nixlore.dev>
In-Reply-To: <313455@nixpkgs.nixlore.dev>
References: <313455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313455/commits/96c623b70529b3897e54d6fae337a5658340fbd6
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-s/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-s/package.nix

diff --git a/pkgs/by-name/gh/gh-s/package.nix b/pkgs/by-name/gh/gh-s/package.nix
new file mode 100644
index 000000000000..93ca5454b29b
--- /dev/null
+++ b/pkgs/by-name/gh/gh-s/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gh-s";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "gennaro-tedesco";
+    repo = "gh-s";
+    rev = "v${version}";
+    hash = "sha256-hLfaAtWiJHCJ7MFz8dg4SJJB2cNY1gKUEwMAdRB4lr8=";
+  };
+
+  vendorHash = "sha256-5UJAgsPND6WrOZZ5PUZNdwd7/0NPdhD1SaZJzZ+2VvM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "Search github repositories interactively";
+    homepage = "https://github.com/gennaro-tedesco/gh-s";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ daru-san ];
+    mainProgram = "gh-s";
+  };
+}
