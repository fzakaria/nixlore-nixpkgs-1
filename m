From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bird: print config file with line numbers during config check
Date: Wed, 28 May 2025 00:31:26 +0000
Message-ID: <411578.patch.14d4a883e8b1@nixpkgs.nixlore.dev>
In-Reply-To: <411578@nixpkgs.nixlore.dev>
References: <411578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411578/commits/14d4a883e8b14e795755039d7ba741e8c89fb2a6
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bird configuration errors only print the line number without context.
Printing the configuration file with line numbers helps to identify the
faulty expression.
---
 nixos/modules/services/networking/bird.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index 7003ec892d27..8a76926dbae5 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -86,7 +86,7 @@ in
       checkPhase = optionalString cfg.checkConfig ''
         ln -s $out bird.conf
         ${cfg.preCheckConfig}
-        bird -d -p -c bird.conf
+        bird -d -p -c bird.conf || { exit=$?; cat -n bird.conf; exit $exit; }
       '';
     };
 
