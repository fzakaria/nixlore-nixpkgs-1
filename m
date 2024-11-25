From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitstatus: trigger rebuild (avoid poisoned darwin entry)
Date: Mon, 25 Nov 2024 22:13:54 +0000
Message-ID: <359133.patch.329eeffaa494@nixpkgs.nixlore.dev>
In-Reply-To: <359133@nixpkgs.nixlore.dev>
References: <359133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359133/commits/329eeffaa4947e85991d8568eaaed301f751eae0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lates build on hydra has unexpected entries when trying to access
`grep`:
    $ nix log /nix/store/blbb8bhxqhpaif73xqnw0n0msf3k5fhl-libgit2-1.8.4
    ...
    /<<NIX>>/cmake-3.30.5/nix-support/setup-hook: line 77: grep: command not found

The change adds a minotr change to the environment to force the rebuild.
---
 pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
index 9881bd480406..c1d4f54cb54f 100644
--- a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
+++ b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
@@ -26,4 +26,9 @@ libgit2.overrideAttrs (oldAttrs: {
   doCheck = false;
 
   patches = [ ];
+
+  # Force the rebuild to evict poisoned cache from hydra:
+  #   https://github.com/NixOS/nixpkgs/issues/358116
+  # TODO: remove the hack on gext stdenv rebuild on darwin.
+  TRIGGER_REBUILD = "1";
 })
