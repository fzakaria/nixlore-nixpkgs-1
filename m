From: "Trim21" <trim21.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update default.nix
Date: Tue, 08 Oct 2024 20:23:45 +0000
Message-ID: <347340.patch.4a3c1f8ceff8@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340/commits/4a3c1f8ceff8db925ecbfc1159d9d63cb943a9de
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-task/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index 8c456874899b..0e591e95ff0e 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -9,7 +9,7 @@
 
 buildGoModule rec {
   pname = "go-task";
-  version = "3.38.0";
+  version = "3.39.2";
 
   src = fetchFromGitHub {
     owner = pname;
@@ -42,6 +42,8 @@ buildGoModule rec {
     "-X=github.com/go-task/task/v3/internal/version.version=${version}"
   ];
 
+  CGO_ENABLED = 0;
+
   postInstall = ''
     ln -s $out/bin/task $out/bin/go-task
 
