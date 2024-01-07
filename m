From: "Doosty" <blaz.prah071@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Sun, 07 Jan 2024 11:40:56 +0000
Message-ID: <279348.patch.10e7bfc6a91e@nixpkgs.nixlore.dev>
In-Reply-To: <279348@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348/commits/10e7bfc6a91ef6e0f843761a6c49e449307009bd
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change the substituting to a shorter version
---
 pkgs/tools/inputmethods/keyd/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
index e6f6505c6476..2bbaa8b96b7d 100644
--- a/pkgs/tools/inputmethods/keyd/default.nix
+++ b/pkgs/tools/inputmethods/keyd/default.nix
@@ -29,11 +29,7 @@ let
       substituteInPlace scripts/${pname} \
         --replace /bin/sh ${runtimeShell}
       substituteInPlace scripts/${pname} \
-        --replace "CONFIG_PATH = os.getenv('HOME')+'/.config/keyd/app.conf'" "CONFIG_PATH = '/etc/keyd/application-mapper/app.conf'"
-      substituteInPlace scripts/${pname} \
-        --replace "LOCKFILE = os.getenv('HOME')+'/.config/keyd/app.lock'" "LOCKFILE = '/etc/keyd/application-mapper/app.lock'"
-      substituteInPlace scripts/${pname} \
-        --replace "LOGFILE = os.getenv('HOME')+'/.config/keyd/app.log'" "LOGFILE = '/etc/keyd/application-mapper/app.log'"
+        --replace "os.getenv('HOME')+'/.config/keyd" "'/etc/keyd/application-mapper"
       substituteInPlace scripts/${pname} \
         --replace "~/.config/keyd/app.conf" "/etc/keyd/application-mapper/app.conf"
     '';
