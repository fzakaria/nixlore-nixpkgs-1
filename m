From: =?utf-8?q?Dennis_V=C3=A6rum?= <6872940+dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cobang: set `platform` to support `lib.platforms.linux`
Date: Thu, 11 Jul 2024 19:14:46 +0000
Message-ID: <326368.patch.c8510e5cf20b@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368/commits/c8510e5cf20bcd35783ef0935fbbbdd2a2a670d5
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built cobang on the architecture `aarch64-linux` and it works for me.
Since the program is written in python I will assume that it will work on all Linux architectures so I have set `platform` to support `lib.platforms.linux`
---
 pkgs/applications/misc/cobang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
index 0aca420fc7a4..e20bf9b818ad 100644
--- a/pkgs/applications/misc/cobang/default.nix
+++ b/pkgs/applications/misc/cobang/default.nix
@@ -97,8 +97,8 @@ buildPythonApplication rec {
     description = "QR code scanner desktop app for Linux";
     homepage = "https://github.com/hongquan/CoBang";
     license = licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with maintainers; [ aleksana dvaerum ];
     mainProgram = "cobang";
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 }
