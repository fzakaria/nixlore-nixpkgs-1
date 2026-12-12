From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux-exploit-suggester: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:10:35 +0000
Message-ID: <601253.patch.6fb93d96d14e@nixpkgs.nixlore.dev>
In-Reply-To: <601253@nixpkgs.nixlore.dev>
References: <601253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601253/commits/6fb93d96d14e4d3c10f4b8a9edc5922652e246df
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-exploit-suggester/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/linux-exploit-suggester/package.nix b/pkgs/by-name/li/linux-exploit-suggester/package.nix
index 5d4dc62fe782..0a281841907e 100644
--- a/pkgs/by-name/li/linux-exploit-suggester/package.nix
+++ b/pkgs/by-name/li/linux-exploit-suggester/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,6 +16,12 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-a6SS1GS0qc1BW0w9Er8LA7K4pRMYnfHtmjUNwBF5Gtg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/linux-exploit-suggester
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
