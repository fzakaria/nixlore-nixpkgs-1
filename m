From: "Someone Serge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] implot.tests.implot-demos: don't build on Darwin or aarch64
Date: Fri, 12 Apr 2024 19:09:23 +0000
Message-ID: <303682.patch.5940b0974da9@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682/commits/5940b0974da95bfaab0016f1ec0d5ff8929b5b39
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/implot/demos/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/im/implot/demos/default.nix b/pkgs/by-name/im/implot/demos/default.nix
index 43426777e45f..84a7ed398b64 100644
--- a/pkgs/by-name/im/implot/demos/default.nix
+++ b/pkgs/by-name/im/implot/demos/default.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Standalone ImPlot Demos";
     homepage = "https://github.com/epezent/implot_demos";
+    broken =
+      stdenv.hostPlatform.isAarch64 # Target "mandel" relies on AVX2
+      || stdenv.isDarwin;
     license = licenses.mit;
     maintainers = with maintainers; [ SomeoneSerge ];
     mainProgram = "implot-demos";
