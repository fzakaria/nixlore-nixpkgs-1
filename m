From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] foot: disable -Werror
Date: Fri, 02 Aug 2024 15:41:00 +0000
Message-ID: <331804.patch.cff2cfd9ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <331804@nixpkgs.nixlore.dev>
References: <331804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331804/commits/cff2cfd9ba6dc5fdf418fdf5b40e847e06cc7654
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes compilation with clang (-Wunused-command-line-argument) and
probably makes compilation with different compiler versions more
robust.
---
 pkgs/applications/terminal-emulators/foot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
index 0293ca6739ab..04d1050600e2 100644
--- a/pkgs/applications/terminal-emulators/foot/default.nix
+++ b/pkgs/applications/terminal-emulators/foot/default.nix
@@ -156,6 +156,8 @@ stdenv.mkDerivation {
     "-Dcustom-terminfo-install-location=${terminfoDir}"
     # Install systemd user units for foot-server
     "-Dsystemd-units-dir=${placeholder "out"}/lib/systemd/user"
+    # Especially -Wunused-command-line-argument is a problem with clang
+    "-Dwerror=false"
   ];
 
   # build and run binary generating PGO profiles,
