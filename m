From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git: link git-credential-osxkeychain into standard path
Date: Wed, 08 Jan 2025 04:18:33 +0000
Message-ID: <372028.patch.2fc18d426cc5@nixpkgs.nixlore.dev>
In-Reply-To: <372028@nixpkgs.nixlore.dev>
References: <372028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372028/commits/2fc18d426cc54eed1ad935ad1d373505ea792859
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Git that Apple ships has this at this location `$(git
--exec-path)/git-credential-osxkeychain`, while we previously only
linked it into `$out/bin`. Link it to the former as well to maintain
compatibility with tooling that expects it to be where Apple’s Git
distribution puts it.
---
 pkgs/applications/version-management/git/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 082b1c9f37aa..4dd0f9c7c888 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -283,6 +283,7 @@ stdenv.mkDerivation (finalAttrs: {
        done
      '')
    + lib.optionalString osxkeychainSupport ''
+    ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
     # enable git-credential-osxkeychain on darwin if desired (default)
     mkdir -p $out/etc
     cat > $out/etc/gitconfig << EOF
