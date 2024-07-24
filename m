From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gnuradio3_9: don't use confusing `with python.pkgs;` (in 1 place)
Date: Wed, 24 Jul 2024 16:01:57 +0000
Message-ID: <329693.patch.5b48a7c09a4b@nixpkgs.nixlore.dev>
In-Reply-To: <329693@nixpkgs.nixlore.dev>
References: <329693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329693/commits/5b48a7c09a4bac4aa547bbaa1e54da4f49c59fc2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.9.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.9.nix b/pkgs/applications/radio/gnuradio/3.9.nix
index b6a8ebd2dd8e..80be5b79c8aa 100644
--- a/pkgs/applications/radio/gnuradio/3.9.nix
+++ b/pkgs/applications/radio/gnuradio/3.9.nix
@@ -102,11 +102,11 @@ let
         libunwind
         thrift
       ];
-      pythonRuntime = with python.pkgs; [
+      pythonRuntime = [
         python.pkgs.thrift
         # For gr-perf-monitorx
-        matplotlib
-        networkx
+        python.pkgs.matplotlib
+        python.pkgs.networkx
       ];
       cmakeEnableFlag = "GR_CTRLPORT";
     };
