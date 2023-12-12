From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop-beta: fix missing `callPackage`
Date: Tue, 12 Dec 2023 07:20:10 +0000
Message-ID: <273721.patch.30ffaf52faba@nixpkgs.nixlore.dev>
In-Reply-To: <273721@nixpkgs.nixlore.dev>
References: <273721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273721/commits/30ffaf52faba3c391e7ac123cb27708b4a32dad8
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/signal-desktop/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 085f8e5d895b..364843e7bfa8 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -2,5 +2,5 @@
   signal-desktop = if hostPlatform.system == "aarch64-linux"
     then callPackage ./signal-desktop-aarch64.nix { }
     else callPackage ./signal-desktop.nix { };
-  signal-desktop-beta = ./signal-desktop-beta.nix;
+  signal-desktop-beta = callPackage ./signal-desktop-beta.nix{ };
 }
