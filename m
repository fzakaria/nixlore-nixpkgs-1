From: "RoomCays" <roomcays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Possible fix for problems with running gitwatch as systemd userspace service (https://discourse.nixos.org/t/i-think-i-found-a-bug-in-gitwatch-package-but-i-dont-know-how-to-verify-and-possibly-fix-it/58167)
Date: Thu, 16 Jan 2025 11:55:03 +0000
Message-ID: <374287.patch.bdfb3b951eaf@nixpkgs.nixlore.dev>
In-Reply-To: <374287@nixpkgs.nixlore.dev>
References: <374287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374287/commits/bdfb3b951eaf634719a4b2b3bcc1ea54590ed11f
X-GitHub-Login: roomcays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitwatch/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gi/gitwatch/package.nix b/pkgs/by-name/gi/gitwatch/package.nix
index 2bbd9a22c900..07c686e92835 100644
--- a/pkgs/by-name/gi/gitwatch/package.nix
+++ b/pkgs/by-name/gi/gitwatch/package.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
 
   git,
+  gnugrep,
+  gnused,
   openssh,
   inotify-tools,
 }:
@@ -42,6 +44,8 @@ runCommand "gitwatch"
       --prefix PATH ';' ${
         lib.makeBinPath [
           git
+          gnugrep
+          gnused
           inotify-tools
           openssh
         ]
