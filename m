From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-jump: init at 0.3.1
Date: Mon, 26 May 2025 20:21:26 +0000
Message-ID: <411231.patch.f0bef342fb99@nixpkgs.nixlore.dev>
In-Reply-To: <411231@nixpkgs.nixlore.dev>
References: <411231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411231/commits/f0bef342fb99aa347f02241ddaff862da7d1ff6a
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-jump/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-jump/package.nix

diff --git a/pkgs/by-name/gi/git-jump/package.nix b/pkgs/by-name/gi/git-jump/package.nix
new file mode 100644
index 000000000000..f62d865f8573
--- /dev/null
+++ b/pkgs/by-name/gi/git-jump/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildNpmPackage,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "git-jump";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "mykolaharmash";
+    repo = "git-jump";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0jX7IiYWLgzjZDEc4lXylqkHqawgnOKI4I9ShzlC+8U=";
+  };
+
+  npmDepsHash = "sha256-9f3Ws2V6li+u6qVMD3J6IHSNvG5TGvj0XfAZArgIi1w=";
+
+  postInstall = ''
+    installManPage git-jump.1
+  '';
+
+  preFixup = ''
+    rm $out/lib/node_modules/git-jump/node_modules/.bin/{tsc,tsserver}
+  '';
+
+  meta = {
+    description = "Improved navigation between Git branches";
+    homepage = "https://github.com/mykolaharmash/git-jump";
+    license = lib.licenses.mit;
+    mainProgram = "git-jump";
+    maintainers = with lib.maintainers; [ juliusfreudenberger ];
+  };
+})
