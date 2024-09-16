From: "Patrick Collins" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix typo that breaks services.nfs.settings
Date: Mon, 16 Sep 2024 03:14:31 +0000
Message-ID: <342200.patch.664d4ccc2458@nixpkgs.nixlore.dev>
In-Reply-To: <342200@nixpkgs.nixlore.dev>
References: <342200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342200/commits/664d4ccc245842caa61104dae4fd7ac032b16848
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently will always fail when nfs.server.hostName is specified alongside nfs.settings.
---
 nixos/modules/tasks/filesystems/nfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index a81bec27bce2..f5e205e26e94 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -16,7 +16,7 @@ let
     lib.optionalAttrs (cfg.server.nproc != null) {
       nfsd.threads = cfg.server.nproc;
     } // lib.optionalAttrs (cfg.server.hostName != null) {
-      nfsd.host= cfg.hostName;
+      nfsd.host = cfg.server.hostName;
     } // lib.optionalAttrs (cfg.server.mountdPort != null) {
       mountd.port = cfg.server.mountdPort;
     } // lib.optionalAttrs (cfg.server.statdPort != null) {
