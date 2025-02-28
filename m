From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] gitlab: allow to use bundler from nixpkgs, rather than bundler from Gemfile.lock
Date: Fri, 28 Feb 2025 01:56:17 +0000
Message-ID: <385695.patch.7a5d49cd2cda@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/7a5d49cd2cda0924b5cfded74a53466bac74e42e
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 469728b04258faaeda02178a9322b8c899b87817)
---
 nixos/modules/services/misc/gitlab.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 2b10a4d9247d..17de22550f71 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -184,6 +184,9 @@ let
     prometheus_multiproc_dir = "/run/gitlab";
     RAILS_ENV = "production";
     MALLOC_ARENA_MAX = "2";
+    # allow to use bundler version from nixpkgs
+    # rather than version listed in Gemfile.lock
+    BUNDLER_VERSION = pkgs.bundler.version;
   } // cfg.extraEnv;
 
   runtimeDeps = [ git ] ++ (with pkgs; [
