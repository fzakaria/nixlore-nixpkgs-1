From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gaugePlugins.dotnet: add missing dependency on libgcc
Date: Mon, 09 Sep 2024 06:21:34 +0000
Message-ID: <340687.patch.2bffedab891c@nixpkgs.nixlore.dev>
In-Reply-To: <340687@nixpkgs.nixlore.dev>
References: <340687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340687/commits/2bffedab891c1f60423531f71dc22777723b410d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49626e8c943f4d40063af98a37445e2526ef13dd)
---
 pkgs/development/tools/gauge/plugins/dotnet/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/gauge/plugins/dotnet/default.nix b/pkgs/development/tools/gauge/plugins/dotnet/default.nix
index 7cf99f2e7b4f..2b79004073ec 100644
--- a/pkgs/development/tools/gauge/plugins/dotnet/default.nix
+++ b/pkgs/development/tools/gauge/plugins/dotnet/default.nix
@@ -1,6 +1,7 @@
 { lib
 , makeGaugePlugin
 , gauge-unwrapped
+, stdenv
 }:
 
 makeGaugePlugin {
@@ -11,6 +12,8 @@ makeGaugePlugin {
   releasePrefix = "gauge-dotnet-";
   isCrossArch = true;
 
+  buildInputs = [ stdenv.cc.cc.lib ];
+
   meta = {
     description = "Gauge plugin that lets you write tests in C#";
     homepage = "https://github.com/getgauge/gauge-dotnet/";
