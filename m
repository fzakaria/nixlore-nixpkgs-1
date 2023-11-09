From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] mixRelease: remove all files for Microsoft Windows
Date: Thu, 09 Nov 2023 06:15:53 +0000
Message-ID: <266397.patch.2f375c8e66a1@nixpkgs.nixlore.dev>
In-Reply-To: <266397@nixpkgs.nixlore.dev>
References: <266397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266397/commits/2f375c8e66a1aea4d4aea3b3193982e43c790243
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 6340149fae5b..d58510abe98e 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -129,9 +129,9 @@ stdenv.mkDerivation (overridable // {
   '';
 
   postFixup = ''
-    if [ -e "$out/bin/${pname}.bat" ]; then # absent in special cases, i.e. elixir-ls
-      rm "$out/bin/${pname}.bat" # windows file
-    fi
+    # Remove files for Microsoft Windows
+    rm -f "$out"/bin/*.bat
+
     # contains secrets and should not be in the nix store
     # TODO document how to handle RELEASE_COOKIE
     # secrets should not be in the nix store.
