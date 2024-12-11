From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs/yubikey-touch-detector: add PartOf=graphical-session.target
Date: Wed, 11 Dec 2024 04:34:52 +0000
Message-ID: <364117.patch.fae5d6025cf7@nixpkgs.nixlore.dev>
In-Reply-To: <364117@nixpkgs.nixlore.dev>
References: <364117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364117/commits/fae5d6025cf7ba674a1f48269610064a83464dc9
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yubikey-touch-detector.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/yubikey-touch-detector.nix b/nixos/modules/programs/yubikey-touch-detector.nix
index 42beabbc4e94..2986c1344327 100644
--- a/nixos/modules/programs/yubikey-touch-detector.nix
+++ b/nixos/modules/programs/yubikey-touch-detector.nix
@@ -55,6 +55,7 @@ in
       };
 
       wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
     };
     systemd.user.sockets.yubikey-touch-detector = {
       wantedBy = [ "sockets.target" ];
