From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_19/32]_haskellPackages.pandoc-crossref:_Don=E2=80=98t_ch?= =?utf-8?q?eck?=
Date: Wed, 15 May 2024 12:54:43 +0000
Message-ID: <311940.patch.fb1675a382b5@nixpkgs.nixlore.dev>
In-Reply-To: <311940@nixpkgs.nixlore.dev>
References: <311940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311940/commits/fb1675a382b576270ac14a6cd9b8a415ef5550bd
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 019f3c4b2851..30340d9782bd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -558,6 +558,9 @@ self: super: {
   # 2022-02-14: Strict upper bound: https://github.com/psibi/streamly-bytestring/issues/30
   streamly-bytestring = dontCheck (doJailbreak super.streamly-bytestring);
 
+  # 2024-05-18: Upstream tests against a different pandoc version
+  pandoc-crossref = dontCheck super.pandoc-crossref;
+
   # base bound
   digit = doJailbreak super.digit;
 
