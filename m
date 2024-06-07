From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] just: New test in 1.27.0 assumes JUST_CHOOSER is unset
Date: Fri, 07 Jun 2024 13:36:51 +0000
Message-ID: <318014.patch.faab8c7f052c@nixpkgs.nixlore.dev>
In-Reply-To: <318014@nixpkgs.nixlore.dev>
References: <318014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318014/commits/faab8c7f052c54903142ab7957720eb26408bd4f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21ea0e48c85bd1b674aa77b295b6c727419e9211)
---
 pkgs/by-name/ju/just/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index 6f5d5afa03ef..a8b66340ec22 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=backticks::trailing_newlines_are_stripped" # Wants to use python3 as alternate shell
     "--skip=choose::invoke_error_function" # wants JUST_CHOOSER to be fzf
     "--skip=choose::default" # symlinks cat->fzf which fails as coreutils doesn't understand name
+    "--skip=config::tests::show_arguments" # interferes with JUST_CHOOSER being set
     "--skip=edit::editor_precedence" # trying to run "vim" fails as there's no /usr/bin/env or which in the sandbox to find vim and the dependency is not easily patched
     "--skip=shebang::run_shebang" # test case very rarely fails with "Text file busy"
   ];
