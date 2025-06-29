From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: follow symlinks in completion generation
Date: Sun, 29 Jun 2025 09:13:47 +0000
Message-ID: <420942.patch.ca7d60b6e32d@nixpkgs.nixlore.dev>
In-Reply-To: <420942@nixpkgs.nixlore.dev>
References: <420942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420942/commits/ca7d60b6e32d1ee869017e8eb02247f8a02469f8
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping programs is commonly done using `symlinkJoin`, which symlinks the man pages to the derivation that is actually installed. `-type f` by itself simply ignores such symlinks.
---
 nixos/modules/programs/fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 38700fa387b4..799c5194d575 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -293,7 +293,7 @@ in
                 ''
                   mkdir -p $out
                   if [ -d $package/share/man ]; then
-                    find $package/share/man -type f | xargs ${pkgs.python3.pythonOnBuildForHost.interpreter} ${patchedGenerator}/create_manpage_completions.py --directory $out >/dev/null
+                    find -L $package/share/man -type f | xargs ${pkgs.python3.pythonOnBuildForHost.interpreter} ${patchedGenerator}/create_manpage_completions.py --directory $out >/dev/null
                   fi
                 '';
           in
