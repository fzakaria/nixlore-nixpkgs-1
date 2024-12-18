From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: Add chroot-realpath for systemd-stage-1
Date: Wed, 18 Dec 2024 20:26:36 +0000
Message-ID: <366311.patch.08780ef0aad2@nixpkgs.nixlore.dev>
In-Reply-To: <366311@nixpkgs.nixlore.dev>
References: <366311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366311/commits/08780ef0aad210cde69b575756b2d9e8cdaca367
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index ab2b5a61f12d..54224302e008 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -757,7 +757,8 @@ let
                 pkgs.mypy
                 pkgs.bootspec
               ]
-              ++ optionals clevisTest [ pkgs.klibc ];
+              ++ optionals clevisTest [ pkgs.klibc ]
+              ++ optional systemdStage1 pkgs.chroot-realpath;
 
             nix.settings = {
               substituters = mkForce [ ];
