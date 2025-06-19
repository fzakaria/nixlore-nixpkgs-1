From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/autossh: remove unnecessary system package
Date: Thu, 19 Jun 2025 18:36:19 +0000
Message-ID: <418228.patch.f8d02cb5ed7f@nixpkgs.nixlore.dev>
In-Reply-To: <418228@nixpkgs.nixlore.dev>
References: <418228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418228/commits/f8d02cb5ed7fd415bb7731ad5403301642afdf8b
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd unit directly references the package, so pkgs.autossh
doesn't need to be in the environment for the module to work.
---
 nixos/modules/services/networking/autossh.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index ad8c5c6b38a3..83d0c13772d2 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -110,8 +110,5 @@ in
           };
         })
       ) cfg.sessions;
-
-    environment.systemPackages = [ pkgs.autossh ];
-
   };
 }
