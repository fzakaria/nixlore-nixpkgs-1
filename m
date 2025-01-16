From: "RoomCays" <roomcays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Missing runtime dependencies for gitwatch
Date: Thu, 16 Jan 2025 16:55:31 +0000
Message-ID: <374343.patch.66e0c7a4e4c3@nixpkgs.nixlore.dev>
In-Reply-To: <374343@nixpkgs.nixlore.dev>
References: <374343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374343/commits/66e0c7a4e4c3e4daed881bc539ae76c5eabfa4b2
X-GitHub-Login: roomcays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitwatch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gi/gitwatch/package.nix b/pkgs/by-name/gi/gitwatch/package.nix
index 2bbd9a22c900..468618c604d9 100644
--- a/pkgs/by-name/gi/gitwatch/package.nix
+++ b/pkgs/by-name/gi/gitwatch/package.nix
@@ -4,7 +4,10 @@
   makeWrapper,
   fetchFromGitHub,
 
+  coreutils,
   git,
+  gnugrep,
+  gnused,
   openssh,
   inotify-tools,
 }:
@@ -41,7 +44,10 @@ runCommand "gitwatch"
     wrapProgram $dest \
       --prefix PATH ';' ${
         lib.makeBinPath [
+          coreutils
           git
+          gnugrep
+          gnused
           inotify-tools
           openssh
         ]
