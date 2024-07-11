From: "John Whitman" <johnjameswhitman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/55] ib-{controller,tws}: mark as broken (#324591)
Date: Thu, 11 Jul 2024 15:08:04 +0000
Message-ID: <326331.patch.5b14115c8ef3@nixpkgs.nixlore.dev>
In-Reply-To: <326331@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331/commits/5b14115c8ef3fd21d27ee33397f29f3dee4cbe53
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Marks ib-tws broken.

* Marks ib-controller broken.

* Relocates release note to derivation comment.

---------

Co-authored-by: John Whitman <john@s2sq.com>
Co-authored-by: aleksana <me@aleksana.moe>
---
 pkgs/applications/office/ib/controller/default.nix | 1 +
 pkgs/applications/office/ib/tws/default.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/office/ib/controller/default.nix b/pkgs/applications/office/ib/controller/default.nix
index 6df00fc174ed..c0f49a516311 100644
--- a/pkgs/applications/office/ib/controller/default.nix
+++ b/pkgs/applications/office/ib/controller/default.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Automation Controller for the Trader Work Station of Interactive Brokers";
+    broken = true;  # Ref: https://github.com/NixOS/nixpkgs/issues/40784
     homepage = "https://github.com/ib-controller/ib-controller";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3;
diff --git a/pkgs/applications/office/ib/tws/default.nix b/pkgs/applications/office/ib/tws/default.nix
index 3b267d79f39f..ff8e40199c96 100644
--- a/pkgs/applications/office/ib/tws/default.nix
+++ b/pkgs/applications/office/ib/tws/default.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Trader Work Station of Interactive Brokers";
+    broken = true;  # Ref: https://github.com/NixOS/nixpkgs/issues/40784
     homepage = "https://www.interactivebrokers.com";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
