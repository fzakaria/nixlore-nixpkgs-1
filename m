From: "Kaniel Kirby" <piratey7007@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazysql: init at 0.1.8
Date: Wed, 10 Apr 2024 17:40:02 +0000
Message-ID: <303164.patch.092bb235b8b3@nixpkgs.nixlore.dev>
In-Reply-To: <303164@nixpkgs.nixlore.dev>
References: <303164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303164/commits/092bb235b8b3c755c68a64992a2af6096a92c77e
X-GitHub-Login: kanielrkirby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++++
 pkgs/by-name/la/lazysql/package.nix | 31 +++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/la/lazysql/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26b84016947b..825c628dcea5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10098,6 +10098,12 @@
     githubId = 66669;
     name = "Jeff Zellner";
   };
+  kanielrkirby = {
+    email = "kanielrkirby@runbox.com";
+    name = "Kaniel Kirby";
+    github = "kanielrkirby";
+    githubId = 77940607;
+  };
   k3a = {
     email = "git+nix@catmail.app";
     name = "Mario Hros";
diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
new file mode 100644
index 000000000000..d2fcdaf85d99
--- /dev/null
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, xorg
+}:
+
+buildGoModule rec {
+  pname = "lazysql";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "jorgerojas26";
+    repo = "lazysql";
+    rev = "v${version}";
+    hash = "sha256-yPf9/SM4uET/I8FsDU1le9JgxELu0DR9k7mv8PnBwvQ=";
+  };
+
+  vendorHash = "sha256-tgD6qoCVC1ox15VPJWVvhe4yg3R81ktMuW2dsaU69rY=";
+
+  buildInputs = [
+    xorg.libX11
+  ];
+
+  meta = with lib; {
+    description = "A cross-platform TUI database management tool written in Go.";
+    homepage = "https://github.com/jorgerojas26/lazysql";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kanielrkirby ];
+    mainProgram = "lazysql";
+  };
+}
