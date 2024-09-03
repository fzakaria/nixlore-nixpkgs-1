From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdt: remove (duplicate of md-tui)
Date: Tue, 03 Sep 2024 12:23:25 +0000
Message-ID: <339239.patch.f2e14433d7f0@nixpkgs.nixlore.dev>
In-Reply-To: <339239@nixpkgs.nixlore.dev>
References: <339239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339239/commits/f2e14433d7f07ef9b6e027f5339490bcca6d565d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdt/package.nix | 32 --------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/md/mdt/package.nix

diff --git a/pkgs/by-name/md/mdt/package.nix b/pkgs/by-name/md/mdt/package.nix
deleted file mode 100644
index e52abfe6542e..000000000000
--- a/pkgs/by-name/md/mdt/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, darwin
-, stdenv
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdt";
-  version = "0.8.6";
-
-  src = fetchFromGitHub {
-    owner = "henriklovhaug";
-    repo = "md-tui";
-    rev = "v${version}";
-    hash = "sha256-3lNipCYhzqeAAUQZ2ajcOakNDlwSwbUUvP8Dtu6gBsI=";
-  };
-
-  cargoHash = "sha256-wY/FV0evsz+SZYTL63gReqsy/jfPE39eISs5N7vc3ZU=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
-
-  meta = {
-    description = "Markdown renderer in the terminal";
-    homepage = "https://github.com/henriklovhaug/md-tui";
-    changelog = "https://github.com/henriklovhaug/md-tui/releases/tag/v${version}";
-    license = lib.licenses.agpl3Only;
-    mainProgram = "mdt";
-    maintainers = with lib.maintainers; [ anas ];
-    platforms = with lib.platforms; unix ++ windows;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3ac7e7fcd4f4..d89be65d4e3c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -963,6 +963,7 @@ mapAliases ({
   maui-shell = throw "maui-shell has been removed from nixpkgs, it was broken"; # Added 2024-07-15
   mbox = throw "'mbox' has been removed, as it was broken and unmaintained"; # Added 2023-12-21
   mcomix3 = mcomix; # Added 2022-06-05
+  mdt = md-tui; # Added 2024-09-03
   meme = meme-image-generator; # Added 2021-04-21
   mess = throw "'mess' has been renamed to/replaced by 'mame'"; # Converted to throw 2023-09-10
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
