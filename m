From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/vim: only link `/share/vim-plugins` if vim is enabeld
Date: Fri, 14 Jun 2024 21:15:29 +0000
Message-ID: <319910.patch.aa6cdeebb68d@nixpkgs.nixlore.dev>
In-Reply-To: <319910@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910/commits/aa6cdeebb68dda8f9cf14b38450e8df6397122a9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 1 -
 nixos/modules/programs/vim.nix       | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index a12db529fcdd..f0b711d89798 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -154,7 +154,6 @@ in
         "/share/hunspell"
         "/share/org"
         "/share/themes"
-        "/share/vim-plugins"
         "/share/vulkan"
         "/share/kservices5"
         "/share/kservicetypes5"
diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index 8232340ddebb..e15e383736a6 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -21,5 +21,6 @@ in {
   config = lib.mkIf cfg.defaultEditor {
     environment.systemPackages = [ cfg.package ];
     environment.variables = { EDITOR = lib.mkOverride 900 "vim"; };
+    environment.pathsToLink = [ "/share/vim-plugins" ];
   };
 }
