From: "Sebastian Rasor" <92653912+sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove opinionated --libnotify in systemd service unit
Date: Thu, 18 Jul 2024 05:24:54 +0000
Message-ID: <328095.patch.b25b2a7837fb@nixpkgs.nixlore.dev>
In-Reply-To: <328095@nixpkgs.nixlore.dev>
References: <328095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328095/commits/b25b2a7837fb46da3fba52b700ec4261df44ea4a
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including this opinionated argument completely removes the ability to change the behavior in `$XDG_CONFIG_HOME/yubikey-touch-detector/service.conf`.
---
 pkgs/tools/security/yubikey-touch-detector/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/yubikey-touch-detector/default.nix b/pkgs/tools/security/yubikey-touch-detector/default.nix
index 1cb16d1ca712..3662c609139d 100644
--- a/pkgs/tools/security/yubikey-touch-detector/default.nix
+++ b/pkgs/tools/security/yubikey-touch-detector/default.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
     install -Dm444 -t $out/lib/systemd/user *.{service,socket}
 
     substituteInPlace $out/lib/systemd/user/*.service \
-      --replace /usr/bin/yubikey-touch-detector "$out/bin/yubikey-touch-detector --libnotify"
+      --replace /usr/bin/yubikey-touch-detector "$out/bin/yubikey-touch-detector"
   '';
 
   meta = with lib; {
