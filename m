From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nph: Fix nph -v
Date: Wed, 08 Jan 2025 13:52:41 +0000
Message-ID: <372143.patch.a5b92a6b7857@nixpkgs.nixlore.dev>
In-Reply-To: <372143@nixpkgs.nixlore.dev>
References: <372143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372143/commits/a5b92a6b78570d7814bfbf8bfd9962286fff4221
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would previously fail with:

```shell
> nph -v
/bin/sh: git: not found
```

Now it can show 0.6.1 correctly.

Signed-off-by: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/by-name/np/nph/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/nph/package.nix b/pkgs/by-name/np/nph/package.nix
index 4b40da01048a..60aa0d965f06 100644
--- a/pkgs/by-name/np/nph/package.nix
+++ b/pkgs/by-name/np/nph/package.nix
@@ -10,10 +10,15 @@ let
     nim2 = nim-2_0;
   };
 in
-buildNimPackage' (finalAttrs: {
+buildNimPackage' (finalAttrs: rec {
   pname = "nph";
   version = "0.6.1";
 
+  postPatch = ''
+    substituteInPlace src/nph.nim \
+      --replace-fail 'git describe --long --dirty --always --tags' "echo ${version}"
+  '';
+
   src = fetchFromGitHub {
     owner = "arnetheduck";
     repo = "nph";
