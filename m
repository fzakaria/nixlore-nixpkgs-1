From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: Simplify wrapper for `buildbox-run`
Date: Mon, 14 Apr 2025 19:47:53 +0000
Message-ID: <398654.patch.167884140720@nixpkgs.nixlore.dev>
In-Reply-To: <398654@nixpkgs.nixlore.dev>
References: <398654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398654/commits/167884140720b1bf6eb9f319ce1344a340c26d27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that upstream Buildbox already symlinks
`$out/bin/buildbox-run-bubblewrap` -> `$out/bin/buildbox-run`.

This commits removes the wrapper saved to `$out/bin/buildbox-run` from
`$out/bin/buildbox-run-bubblewrap`, and simply wraps the former with
`bubblewrap` in its `$PATH`.

(cherry picked from commit 4306e838f826e6b8e2a82d143e324f07df71ff85)
---
 pkgs/by-name/bu/buildbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 40b5f2212c14..1a370c55d8c8 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    makeWrapper $out/bin/buildbox-run-bubblewrap $out/bin/buildbox-run --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
+    wrapProgram $out/bin/buildbox-run --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
   '';
 
   meta = {
