From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromSavannah: support repos like emacs/elpa
Date: Sat, 22 Mar 2025 16:21:10 +0000
Message-ID: <392142.patch.4f0189e1a82c@nixpkgs.nixlore.dev>
In-Reply-To: <392142@nixpkgs.nixlore.dev>
References: <392142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392142/commits/4f0189e1a82c7bc7276d88d6ffcd1b5d405efdbd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsavannah/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index 4e1080d2a108..e6828311c22f 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -11,7 +11,11 @@ lib.makeOverridable (
   fetchzip (
     {
       inherit name;
-      url = "https://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo}-${rev}.tar.gz";
+      url =
+        let
+          repo' = lib.last (lib.strings.splitString "/" repo); # support repo like emacs/elpa
+        in
+        "https://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo'}-${rev}.tar.gz";
       meta.homepage = "https://git.savannah.gnu.org/cgit/${repo}.git/";
       passthru.gitRepoUrl = "https://git.savannah.gnu.org/git/${repo}.git";
     }
