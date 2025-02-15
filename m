From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: allow to use bundler from nixpkgs, rather than bundler from Gemfile.lock
Date: Sat, 15 Feb 2025 01:54:48 +0000
Message-ID: <382196.patch.469728b04258@nixpkgs.nixlore.dev>
In-Reply-To: <382196@nixpkgs.nixlore.dev>
References: <382196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382196/commits/469728b04258faaeda02178a9322b8c899b87817
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 3e345f69d50a..245ced135c51 100644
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
