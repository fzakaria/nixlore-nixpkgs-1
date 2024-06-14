From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nano: only link `/share/nano` if nano is enabeld
Date: Fri, 14 Jun 2024 21:15:27 +0000
Message-ID: <319910.patch.fc0512b1d00c@nixpkgs.nixlore.dev>
In-Reply-To: <319910@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910/commits/fc0512b1d00c64d1343b083c88b35311e769a222
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 1 -
 nixos/modules/programs/nano.nix      | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 562100ad6201..cf98e872e6bf 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -153,7 +153,6 @@ in
         "/sbin"
         "/share/emacs"
         "/share/hunspell"
-        "/share/nano"
         "/share/org"
         "/share/themes"
         "/share/vim-plugins"
diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
index 10fa2a0dfbcd..1ae350ea66b2 100644
--- a/nixos/modules/programs/nano.nix
+++ b/nixos/modules/programs/nano.nix
@@ -43,6 +43,7 @@ in
         include "${cfg.package}/share/nano/extra/*.nanorc"
       '') + cfg.nanorc;
       systemPackages = [ cfg.package ];
+      pathsToLink = [ "/share/nano" ];
     };
   };
 }
