From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tests.trivial-builders: Prevent rebuilds when Nix files change
Date: Fri, 12 Jul 2024 02:24:55 +0000
Message-ID: <326430.patch.ea17c502d29f@nixpkgs.nixlore.dev>
In-Reply-To: <326430@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430/commits/ea17c502d29f8d24958f41b4217aafd1a413a28a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to use a Nix file in the path here. By using a different
file we won't cause rebuilds when we change the Nix file, in particular
also when the Nix file is reformatted.
---
 pkgs/build-support/trivial-builders/test/references/apath.txt | 1 +
 .../trivial-builders/test/references/samples.nix              | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/trivial-builders/test/references/apath.txt

diff --git a/pkgs/build-support/trivial-builders/test/references/apath.txt b/pkgs/build-support/trivial-builders/test/references/apath.txt
new file mode 100644
index 000000000000..1258b0506057
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/references/apath.txt
@@ -0,0 +1 @@
+Just some text
diff --git a/pkgs/build-support/trivial-builders/test/references/samples.nix b/pkgs/build-support/trivial-builders/test/references/samples.nix
index 3afb970c08ae..5bafdcd8e7d0 100644
--- a/pkgs/build-support/trivial-builders/test/references/samples.nix
+++ b/pkgs/build-support/trivial-builders/test/references/samples.nix
@@ -18,8 +18,8 @@
   norefsDup = writeText "hi" "hello";
   helloRef = writeText "hi" "hello ${hello}";
   helloRefDup = writeText "hi" "hello ${hello}";
-  path = ./samples.nix;
-  pathLike.outPath = ./samples.nix;
+  path = ./apath.txt;
+  pathLike.outPath = ./apath.txt;
   helloFigletRef = writeText "hi" "hello ${hello} ${figlet}";
   selfRef = runCommand "self-ref-1" { } "echo $out >$out";
   selfRef2 = runCommand "self-ref-2" { } ''echo "${figlet}, $out" >$out'';
