From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitstatus: fix darwin build
Date: Wed, 25 Dec 2024 20:31:16 +0000
Message-ID: <368183.patch.5b8caa6cc636@nixpkgs.nixlore.dev>
In-Reply-To: <368183@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183/commits/5b8caa6cc6366868bb10c61d1a8dc358197b66dd
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin with sandbox disabled the system-wide zsvenv will get sourced
first and will fail the installCheckPhase with
"zsh compinit: insecure directories, run compaudit for list."

By using `-d` this will be prevented.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/gi/gitstatus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
index 04afd67b7c21..d0eab16e0dec 100644
--- a/pkgs/by-name/gi/gitstatus/package.nix
+++ b/pkgs/by-name/gi/gitstatus/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation rec {
     # run zsh as a full-fledged independent process and then wait for it to
     # exit. (The "exit" statements in the zshrc ensure that zsh will exit
     # almost immediately after starting.)
-    ZDOTDIR=. zsh -i &
+    ZDOTDIR=. zsh -d -i &
     wait $!
   '';
 
