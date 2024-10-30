From: =?utf-8?q?Johannes_J=C3=B6ns?= <34899572+jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: various updates (#352190)
Date: Wed, 30 Oct 2024 04:20:51 +0000
Message-ID: <352273.patch.1ae9ac5c1dac@nixpkgs.nixlore.dev>
In-Reply-To: <352273@nixpkgs.nixlore.dev>
References: <352273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352273/commits/1ae9ac5c1dacfeb4e502e3e3e74c7d67ac95bd75
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* discord-canary: 0.0.508 -> 0.0.509

* discord-ptb: 0.0.112 -> 0.0.113

* discord-development: 0.0.32 -> 0.0.33

* pkgsCross.aarch64-darwin.discord-canary: 0.0.617 -> 0.0.618

* pkgsCross.aarch64-darwin.discord-ptb: 0.0.142 -> 0.0.143

(cherry picked from commit 52a9f2036eb3a139453459b16904b972a0984f9a)
---
 .../instant-messengers/discord/default.nix    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 5ecfc69b1956..9f868ba218ef 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -10,15 +10,15 @@ let
     if stdenv.hostPlatform.isLinux then
       {
         stable = "0.0.72";
-        ptb = "0.0.112";
-        canary = "0.0.508";
-        development = "0.0.32";
+        ptb = "0.0.113";
+        canary = "0.0.509";
+        development = "0.0.33";
       }
     else
       {
         stable = "0.0.323";
-        ptb = "0.0.142";
-        canary = "0.0.617";
+        ptb = "0.0.143";
+        canary = "0.0.618";
         development = "0.0.55";
       };
   version = versions.${branch};
@@ -30,15 +30,15 @@ let
       };
       ptb = fetchurl {
         url = "https://ptb.dl2.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
-        hash = "sha256-wJIVKrP+F6IKeE7rT8vAmWRTtvWj9h3vKJDsPu8x2kQ=";
+        hash = "sha256-1Rhn6pH6KvuhGNTymBK01tA78it7JXekG48XvRZQOiA=";
       };
       canary = fetchurl {
         url = "https://canary.dl2.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
-        hash = "sha256-zvjIVXZtYl9GdDCvKyuU+9+rNhRX4fGLpw9jPKEpFCs=";
+        hash = "sha256-jLAeix6IQ6rqOM8NKNryEeswB5VSzc1lIEI7X7Nrc68=";
       };
       development = fetchurl {
         url = "https://development.dl2.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-Ec2kdoVA5NImT4afXi4GZ9GQF8NjT+h7qM7K3w3qrjU=";
+        hash = "sha256-A87sVmaYRjRi0Q9IrXuQBr+yC+FtGgZA2L/9V4WuYbU=";
       };
     };
     x86_64-darwin = {
@@ -48,11 +48,11 @@ let
       };
       ptb = fetchurl {
         url = "https://ptb.dl2.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
-        hash = "sha256-69ioQKRoQ1RTO39BdVppOuwQb/6ylnSy1luMAX5TCeQ=";
+        hash = "sha256-ZbHz0OR7p873U7YpwsHxa3Uuf3uPsmVOQF9exARQzdI=";
       };
       canary = fetchurl {
         url = "https://canary.dl2.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
-        hash = "sha256-L/nnwHNPni93axBvXS4MH/NuoQbl7Ugva2sozVg6GEk=";
+        hash = "sha256-UsJRw7gforZ1OAA6GNtXuTe/y95mIr7R6MRa+qe44tk=";
       };
       development = fetchurl {
         url = "https://development.dl2.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
