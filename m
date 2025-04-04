From: "jolheiser" <git@jolheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-pr: 0.0.2 -> 0.3.0
Date: Fri, 04 Apr 2025 16:21:31 +0000
Message-ID: <396070.patch.6ec658ad6ac3@nixpkgs.nixlore.dev>
In-Reply-To: <396070@nixpkgs.nixlore.dev>
References: <396070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396070/commits/6ec658ad6ac3e754849f1db0abf765260304e8b3
X-GitHub-Login: jolheiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jolheiser <git@jolheiser.com>
---
 pkgs/by-name/gi/git-pr/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-pr/package.nix b/pkgs/by-name/gi/git-pr/package.nix
index abfd057f27a8..2edcddc5acf8 100644
--- a/pkgs/by-name/gi/git-pr/package.nix
+++ b/pkgs/by-name/gi/git-pr/package.nix
@@ -6,16 +6,28 @@
 
 buildGoModule rec {
   pname = "git-pr";
-  version = "0.0.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "picosh";
     repo = "git-pr";
     rev = "v${version}";
-    hash = "sha256-7Ka8p5X8nQBXKiT6QsWOWMQJL8rePKrHz/LZU1W+oQ8=";
+    hash = "sha256-2A2rP7yr8faVoIYAWprr+t7MwDPerhsuOjWWEl1mhXw=";
   };
 
-  vendorHash = "sha256-tu5C7hz6UTgn/jCCotXzZHlUmGVNERhA7Osxi31Domk=";
+  vendorHash = "sha256-7aHr5CWZVmhBiuCXaK49zYJXMufCxZBnS917mF0QJlg=";
+
+  subPackages = [
+    "cmd/ssh"
+    "cmd/web"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
 
   postInstall = ''
     mv $out/bin/ssh $out/bin/git-ssh
