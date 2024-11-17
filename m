From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lact: use --replace-fail
Date: Sun, 17 Nov 2024 03:07:52 +0000
Message-ID: <356625.patch.97a043ae9a35@nixpkgs.nixlore.dev>
In-Reply-To: <356625@nixpkgs.nixlore.dev>
References: <356625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356625/commits/97a043ae9a355b7c3c64097276b230395e90b02f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 149f389b64c8..e9b60d743e1c 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -45,13 +45,13 @@ rustPlatform.buildRustPackage rec {
 
   postPatch = ''
     substituteInPlace lact-daemon/src/server/system.rs \
-      --replace 'Command::new("uname")' 'Command::new("${coreutils}/bin/uname")'
+      --replace-fail 'Command::new("uname")' 'Command::new("${coreutils}/bin/uname")'
 
     substituteInPlace res/lactd.service \
-      --replace ExecStart={lact,$out/bin/lact}
+      --replace-fail ExecStart={lact,$out/bin/lact}
 
     substituteInPlace res/io.github.lact-linux.desktop \
-      --replace Exec={lact,$out/bin/lact}
+      --replace-fail Exec={lact,$out/bin/lact}
   '';
 
   postInstall = ''
