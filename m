From: "Edoardo Tenani" <526307+endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/do/docopts/package.nix
Date: Thu, 06 Feb 2025 16:40:59 +0000
Message-ID: <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864/commits/7247c01979b65e59125c05d474ace5e3895cec1c
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: con-f-use <con-f-use@users.noreply.github.com>
---
 pkgs/by-name/do/docopts/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
index 2011cddab929..f9309fe34222 100644
--- a/pkgs/by-name/do/docopts/package.nix
+++ b/pkgs/by-name/do/docopts/package.nix
@@ -34,6 +34,8 @@ buildGoModule rec {
 
   # Install docopts.sh in PATH to allow sourcing, and replace any binary reference
   # with nixpkgs binary paths.
+  # When updating the package, check very carefully if new dependencies
+  # were added in docopts.sh and add them below accordingly.
   postInstall = ''
     install -D -m 444 $src/docopts.sh $out/bin/docopts.sh
     substituteInPlace $out/bin/docopts.sh \
