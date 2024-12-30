From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/47] haskellPackages.lawful-conversions: relax lower bounds of test suite
Date: Mon, 30 Dec 2024 12:11:02 +0000
Message-ID: <369373.patch.a8f9a9f6fe50@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/a8f9a9f6fe50d5f4e9209c071c45431168dbad7d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8e7ba9b48839..be348ab68718 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -205,6 +205,9 @@ self: super: {
 
   # Too strict lower bound on lens, drop with LTS 23
   provide = doJailbreak super.provide;
+  # Too strict bounds on quickcheck-instances/tasty-qickcheck, drop with LTS 23
+  lawful-conversions = doJailbreak super.lawful-conversions;
+
   # Out of date test data: https://github.com/ocharles/weeder/issues/176
   weeder = appendPatch (pkgs.fetchpatch {
     name = "weeder-2.9.0-test-fix-expected.patch";
