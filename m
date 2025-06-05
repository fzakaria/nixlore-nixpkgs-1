From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python313Packages.opensfm: disable flaky test
Date: Thu, 05 Jun 2025 23:15:41 +0000
Message-ID: <414371.patch.212312400cba@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/212312400cba8de0317eaa65616096f866a5dbb7
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a9641f84e37a9d3626fb08b8e8aa0568c78ab8f)
---
 pkgs/development/python-modules/opensfm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index c7b8f3f7a368..58f6003d7c5a 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -125,6 +125,7 @@ buildPythonPackage rec {
   disabledTests =
     [
       "test_run_all" # Matplotlib issues. Broken integration is less useless than a broken build
+      "test_match_candidates_from_metadata_bow" # flaky
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "test_reconstruction_incremental"
