From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tcl.mkTclDerivation: fix overriding with lib.extendDerivation'
Date: Thu, 30 Nov 2023 15:19:55 +0000
Message-ID: <271213.patch.bf8089402ac2@nixpkgs.nixlore.dev>
In-Reply-To: <271213@nixpkgs.nixlore.dev>
References: <271213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271213/commits/bf8089402ac297238fb2894ffcbe653bda3740ef
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/mk-tcl-derivation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
index 57d60f0f2a65..784520908ac6 100644
--- a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
+++ b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
@@ -68,4 +68,6 @@ let
   }
   ));
 
-in lib.extendDerivation true passthru self
+in lib.extendDerivation' {
+  inherit passthru;
+} self
