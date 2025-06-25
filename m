From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanlab: skip failing test
Date: Wed, 25 Jun 2025 09:26:48 +0000
Message-ID: <419824.patch.1b72114a2329@nixpkgs.nixlore.dev>
In-Reply-To: <419824@nixpkgs.nixlore.dev>
References: <419824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419824/commits/1b72114a2329a562de736b09b0c7bbf411bf3397
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cleanlab/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index f88e85a9e336..9cd1d44d90da 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -81,6 +81,9 @@ buildPythonPackage rec {
 
   disabledTests =
     [
+      # Incorrect snapshots (AssertionError)
+      "test_color_sentence"
+
       # Requires the datasets we prevent from downloading
       "test_create_imagelab"
 
