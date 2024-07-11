From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: fix build by using python311
Date: Thu, 11 Jul 2024 22:52:42 +0000
Message-ID: <326396.patch.4332a6368105@nixpkgs.nixlore.dev>
In-Reply-To: <326396@nixpkgs.nixlore.dev>
References: <326396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326396/commits/4332a6368105381c9fd310c59a4b00e267633eed
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/floorp/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index ff36607709bc..1e1a300b7f33 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -2,10 +2,11 @@
 , lib
 , fetchFromGitHub
 , buildMozillaMach
+, python311
 , nixosTests
 }:
 
-((buildMozillaMach rec {
+(((buildMozillaMach rec {
   pname = "floorp";
   packageVersion = "11.14.1";
   applicationName = "Floorp";
@@ -61,7 +62,7 @@
   enableOfficialBranding = false;
   googleAPISupport = true;
   mlsAPISupport = true;
-}).overrideAttrs (prev: {
+}).override { python3 = python311; }).overrideAttrs (prev: {
   MOZ_DATA_REPORTING = "";
   MOZ_TELEMETRY_REPORTING = "";
 })
