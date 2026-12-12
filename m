From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] mutt-wizard: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:35 +0000
Message-ID: <601311.patch.8a07671f53ec@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/8a07671f53ec927b63c0dfafe7b30f5e3350a3ba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutt-wizard/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mu/mutt-wizard/package.nix b/pkgs/by-name/mu/mutt-wizard/package.nix
index e8b249856a96..aea2a0bc6bc6 100644
--- a/pkgs/by-name/mu/mutt-wizard/package.nix
+++ b/pkgs/by-name/mu/mutt-wizard/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,6 +16,12 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-1/+awwoAqD8Xm3hULcbpeTaLOHVuYRA4PPr3cq5Gy20=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/mw, bin/mailsync and lib/mutt-wizard/openfile
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = {
