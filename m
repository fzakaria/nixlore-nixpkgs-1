From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitMinimal: fix compilation on OpenBSD
Date: Fri, 21 Feb 2025 18:41:24 +0000
Message-ID: <384006.patch.893d3baee316@nixpkgs.nixlore.dev>
In-Reply-To: <384006@nixpkgs.nixlore.dev>
References: <384006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384006/commits/893d3baee316aa77b3ef1d1fe34d8d6f35d49324
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linked patch is in submission to the git mailing list.
---
 pkgs/applications/version-management/git/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index ded7316167c7..a789d4858653 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./git-sh-i18n.patch
     ./git-send-email-honor-PATH.patch
     ./installCheck-path.patch
+    (fetchpatch {
+      name = "openbsd-defs.patch";
+      url = "https://lore.kernel.org/git/20250221180225.3176533-1-audrey@rhelmot.io/raw";
+      hash = "sha256-s9W+IurTbKzqeZl40VmU4UrmAhs58LTMaD+N/6yh5gw=";
+    })
   ] ++ lib.optionals withSsh [
     ./ssh-path.patch
   ] ++ lib.optionals (guiSupport && stdenv.hostPlatform.isDarwin) [
