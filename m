From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] gauge: add passthru.withPlugins helper function
Date: Tue, 12 Mar 2024 10:59:40 +0000
Message-ID: <295283.patch.7ca64f236387@nixpkgs.nixlore.dev>
In-Reply-To: <295283@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283/commits/7ca64f2363872d09edf146391538b8493883d780
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gauge/wrapper.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/gauge/wrapper.nix b/pkgs/development/tools/gauge/wrapper.nix
index cbc192bf12c4..12e2923ada05 100644
--- a/pkgs/development/tools/gauge/wrapper.nix
+++ b/pkgs/development/tools/gauge/wrapper.nix
@@ -1,4 +1,5 @@
 { gauge-unwrapped
+, gauge
 , makeWrapper
 , stdenvNoCC
 , lib
@@ -44,5 +45,7 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ gauge-unwrapped makeWrapper xorg.lndir ];
 
+  passthru.withPlugins = f: gauge.override { plugins = f gaugePlugins; };
+
   inherit (gauge-unwrapped) meta;
 }
