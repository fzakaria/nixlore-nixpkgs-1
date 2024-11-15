From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buf-language-server: remove
Date: Fri, 15 Nov 2024 17:55:29 +0000
Message-ID: <356235.patch.481e4d85ca2b@nixpkgs.nixlore.dev>
In-Reply-To: <356235@nixpkgs.nixlore.dev>
References: <356235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356235/commits/481e4d85ca2b02b78fe879b96329a5f0c638ff99
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has been archived.

(cherry picked from commit 755426d84b88fccc0d499594b228700bd68ae775)
---
 .../bu/buf-language-server/package.nix        | 28 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/bu/buf-language-server/package.nix

diff --git a/pkgs/by-name/bu/buf-language-server/package.nix b/pkgs/by-name/bu/buf-language-server/package.nix
deleted file mode 100644
index 012041064f21..000000000000
--- a/pkgs/by-name/bu/buf-language-server/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "buf-language-server";
-  version = "unstable-2022-08-19";
-
-  src = fetchFromGitHub {
-    owner = "bufbuild";
-    repo = pname;
-    rev = "6f08a7eed22c5a178cb55613f454319e09be112c";
-    sha256 = "sha256-UHsWrWDOC/f3YS2g533CgUkuUmz4MUQRunClQiY/YPQ=";
-  };
-
-  vendorHash = "sha256-ORzCOmBx6k1GZj6pYLhqPsdneCc7Tt1yHpI5mw5ruFU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = with lib; {
-    description = "Language server for protocol buffers";
-    mainProgram = "bufls";
-    homepage = "https://github.com/bufbuild/buf-language-server";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ svrana ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2b156761aa47..063f07ebbb3c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -156,6 +156,7 @@ mapAliases {
   bpftool = throw "'bpftool' has been renamed to/replaced by 'bpftools'"; # Converted to throw 2024-10-17
   brasero-original = lib.warn "Use 'brasero-unwrapped' instead of 'brasero-original'" brasero-unwrapped; # Added 2024-09-29
   bs-platform = throw "'bs-platform' was removed as it was broken, development ended and 'melange' has superseded it"; # Added 2024-07-29
+  buf-language-server = throw "'buf-language-server' was removed as its development has moved to the 'buf' package"; # Added 2024-11-15
 
   budgie = throw "The `budgie` scope has been removed and all packages moved to the top-level"; # Added 2024-07-14
   budgiePlugins = throw "The `budgiePlugins` scope has been removed and all packages moved to the top-level"; # Added 2024-07-14
