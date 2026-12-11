From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] phrase-cli: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:17:41 +0000
Message-ID: <600999.patch.1b7b31394948@nixpkgs.nixlore.dev>
In-Reply-To: <600999@nixpkgs.nixlore.dev>
References: <600999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600999/commits/1b7b31394948a4aa81d21f79e7c65b6f0e732ed1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phrase-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/phrase-cli/package.nix b/pkgs/by-name/ph/phrase-cli/package.nix
index 1abab7ff6339..bb7cee538186 100644
--- a/pkgs/by-name/ph/phrase-cli/package.nix
+++ b/pkgs/by-name/ph/phrase-cli/package.nix
@@ -23,6 +23,8 @@ buildGoModule (finalAttrs: {
     ln -s $out/bin/phrase-cli $out/bin/phrase
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "http://docs.phraseapp.com";
     description = "PhraseApp API v2 Command Line Client";
