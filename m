From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] restate: document reason for disabling certain tests
Date: Sat, 15 Feb 2025 19:20:41 +0000
Message-ID: <382395.patch.a5d380156c50@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395/commits/a5d380156c504039684079b822753570ccada80a
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index aef3e151d0a8..d0084e3060e8 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -93,6 +93,7 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
+  # Disable flaky tests, see: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2726541403
   checkFlags = [
     "--skip replicated_loglet"
     "--skip fast_forward_over_trim_gap"
