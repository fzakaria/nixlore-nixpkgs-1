From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.1_=E2=86=92_1.2?=
Date: Sat, 07 Jun 2025 00:34:27 +0000
Message-ID: <413302.c2951310839@nixpkgs.nixlore.dev>
In-Reply-To: <413302@nixpkgs.nixlore.dev>
References: <413302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413302#issuecomment-2951310839
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg got a hash mismatch for `src` on `aarch64-linux` and on my local `x86_64-linux` I also get a different hash, same in GitHub Actions. On 12b38cac16dc54634f4ad03e6ef03867a4190fbc however I get the same hash as you, so I assume this is caused by `leaveDotGit = true;`. Maybe you could try something like the following to keep the FOD reproducible?
```diff
diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 5e62e7ee8b..a157b678c8 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -25,8 +25,12 @@
   src = fetchgit {
     url = "https://seed.radicle.xyz/z3gqcJUoA1n9HaHKufZs5FCSGazv5.git";
     rev = "refs/namespaces/z6MkireRatUThvd3qzfKht1S44wpm4FEWSSa4PRMTSQZ3voM/refs/tags/v${version}";
-    hash = "sha256-V877gy5k3HNU+c1EeV6mLv0E0tEgo3nMBhtUTkTggog=";
+    hash = "sha256-yfO7iM/gl6LkHS2VFqPdMfdrLj9bCHkdxYnZ11neVTk=";
     leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse HEAD > $out/.git_head
+      rm -rf $out/.git
+    '';
   };
   useFetchCargoVendor = true;
   cargoHash = "sha256-/6VlRwWtJfHf6tXD2HJUTbThwTYeZFTJqtaxclrm3+c=";
@@ -39,7 +43,7 @@
   nativeCheckInputs = [ git ];
 
   preBuild = ''
-    export GIT_HEAD=$(git -c "safe.directory=$src" -C $src rev-parse HEAD)
+    export GIT_HEAD=$(<$src/.git_head)
   '';
 
   # tests regularly time out on aarch64
```
