From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchFromGitHub: expose tag/release changelogs in meta
Date: Tue, 18 Feb 2025 17:01:26 +0000
Message-ID: <383154.patch.3e3b81f0d3b0@nixpkgs.nixlore.dev>
In-Reply-To: <383154@nixpkgs.nixlore.dev>
References: <383154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383154/commits/3e3b81f0d3b0b9a48635fae1b8494304bb8ff99f
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index f5e57b788224..11f8bb6dbe74 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -31,6 +31,9 @@ let
   } // lib.optionalAttrs (position != null) {
     # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
     position = "${position.file}:${toString position.line}";
+  } // {
+    # GitHub exposes tag/release descriptions suitable for referencing
+    changelog = meta.changelog or (if tag != null then "${baseUrl}/releases/tag/${tag}/CHANGELOG.md" else []);
   };
   passthruAttrs = removeAttrs args [ "owner" "repo" "tag" "rev" "fetchSubmodules" "forceFetchGit" "private" "githubBase" "varPrefix" ];
   varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
