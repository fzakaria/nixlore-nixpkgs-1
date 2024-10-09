From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotemplate: fix reported version
Date: Wed, 09 Oct 2024 14:55:38 +0000
Message-ID: <347503.patch.5f55af75f130@nixpkgs.nixlore.dev>
In-Reply-To: <347503@nixpkgs.nixlore.dev>
References: <347503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347503/commits/5f55af75f130ee21769fce8a24ff5e3d5e8da0b6
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the release version (currently 3.9.1) via `-ldflags` as
specified from upstream.

See https://github.com/coveooss/gotemplate/issues/262
---
 pkgs/development/tools/gotemplate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/gotemplate/default.nix b/pkgs/development/tools/gotemplate/default.nix
index b950f5865ce6..4987b4f758f6 100644
--- a/pkgs/development/tools/gotemplate/default.nix
+++ b/pkgs/development/tools/gotemplate/default.nix
@@ -13,6 +13,10 @@ buildGo123Module rec {
 
   vendorHash = "sha256-xtvexOmzTXjP3QsGp0aL3FdJe3mdBSCnTeM6hLq/tIo=";
 
+  # This is the value reported when running `gotemplate --version`,
+  # see https://github.com/coveooss/gotemplate/issues/262
+  ldflags = [ "-X main.version=${version}" ];
+
   meta = with lib; {
     description = "CLI for go text/template";
     mainProgram = "gotemplate";
