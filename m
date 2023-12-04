From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: use pkgs.stdenv instead of options.nixpkgs.hostPlatform
Date: Mon, 04 Dec 2023 18:46:17 +0000
Message-ID: <272106.patch.46e19d74119d@nixpkgs.nixlore.dev>
In-Reply-To: <272106@nixpkgs.nixlore.dev>
References: <272106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272106/commits/46e19d74119dd5a4ff2c5f82a4f88688c58aac0d
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index d4fa707b2dd5..8a80afe78448 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -488,9 +488,9 @@ in
                       extraConfig = { options, ... }: {
                         _file = "module at ${__curPos.file}:${toString __curPos.line}";
                         config = {
-                          nixpkgs = if options.nixpkgs?hostPlatform && host.options.nixpkgs.hostPlatform.isDefined
-                                    then { inherit (host.config.nixpkgs) hostPlatform; }
-                                    else { inherit (host.config.nixpkgs) localSystem; }
+                          nixpkgs = if pkgs.stdenv ? hostPlatform
+                                    then { inherit (pkgs.stdenv) hostPlatform; }
+                                    else { inherit (pkgs.stdenv) localSystem; }
                           ;
                           boot.isContainer = true;
                           networking.hostName = mkDefault name;
