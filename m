From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anubis: preserve runtime directory
Date: Wed, 14 May 2025 16:25:11 +0000
Message-ID: <407068.patch.5ac9c24d0ce5@nixpkgs.nixlore.dev>
In-Reply-To: <407068@nixpkgs.nixlore.dev>
References: <407068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407068/commits/5ac9c24d0ce531f31c65ae32bbcf35d05ee9771e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, if multiple instances of anubis are running, stopping one
of them will cause systemd to delete /run/anubis, breaking all the
others.
---
 nixos/modules/services/networking/anubis.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index 2d63fa4ecc59..bb775052e199 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -276,6 +276,7 @@ in
           ExecStart = lib.concatStringsSep " " (
             (lib.singleton (lib.getExe cfg.package)) ++ instance.extraFlags
           );
+          RuntimeDirectoryPreserve = "yes";
           RuntimeDirectory =
             if
               lib.any (lib.hasPrefix "/run/anubis") (
