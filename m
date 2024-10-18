From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: 0.6.0 -> 0.7.0
Date: Fri, 18 Oct 2024 18:01:12 +0000
Message-ID: <347635.r2378690501@nixpkgs.nixlore.dev>
In-Reply-To: <347635@nixpkgs.nixlore.dev>
References: <347635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347635#pullrequestreview-2378690501
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce it

My proposed patch
```patch
diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
index f1cc659b3225..45d9e20d763f 100644
--- a/pkgs/by-name/gi/git-spice/package.nix
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGo123Module,
   fetchFromGitHub,
   git,
@@ -31,6 +32,13 @@ buildGo123Module rec {
     "-X=main._version=${version}"
   ];

+  __darwinAllowLocalNetworking = true;
+
+  preCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+    # timeout
+    rm testdata/script/branch_submit_remote_prompt.txt
+  '';
+
   passthru.updateScript = nix-update-script { };

   meta = {
```
_How to apply (pick one):_

a. `curl -L "https://gist.github.com/pbsds/bfe19ca05db6496a26cf539a77cbbf82/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
