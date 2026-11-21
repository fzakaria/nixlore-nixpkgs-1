From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/movim: include forgotten flags
Date: Sat, 21 Nov 2026 05:45:40 +0000
Message-ID: <591174.patch.0809cdfc6604@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/0809cdfc66040975727c9fab4ece790d59c48cdd
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054540.PUsQVUh7R-RKYOc73niJS_pfVYAtO0G6s_SO8abqv28@z>

---
 nixos/modules/services/web-apps/movim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 34ca2a706de9..7294748cbf89 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -883,14 +883,14 @@ in
         ''
         + lib.optionalString (podConfigFlags != "") (
           let
-            flags = lib.concatStringsSep " " (
+            flags = lib.escapeShellArgs (
               [ "--no-interaction" ]
               ++ lib.optional cfg.debug "-vvv"
               ++ lib.optional (!cfg.debug && cfg.verbose) "-v"
             );
           in
           ''
-            ${lib.getExe cfg.finalPackage} config ${podConfigFlags}
+            ${lib.getExe cfg.finalPackage} ${flags} config ${podConfigFlags}
           ''
         );
       };
