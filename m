From: "Elijah M. Immer" <me@eimmer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noisetorch: add `meta.mainProgram`
Date: Sat, 03 Feb 2024 19:49:45 +0000
Message-ID: <286136.patch.2a343855de6d@nixpkgs.nixlore.dev>
In-Reply-To: <286136@nixpkgs.nixlore.dev>
References: <286136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286136/commits/2a343855de6d1225800c6cb0eb4c312b5c430fc2
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `lib.getExe`'s feature to use the package's name as the binary is
deprecated, and `pkgs/README.md` says:
> `meta.mainProgram` must be set when appropriate.

This just adds the `meta.mainProgram` to `noisetorch` as it's the only
binary.
---
 pkgs/applications/audio/noisetorch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
index 51b565bc3e74..78f50cbbedbc 100644
--- a/pkgs/applications/audio/noisetorch/default.nix
+++ b/pkgs/applications/audio/noisetorch/default.nix
@@ -37,5 +37,6 @@ buildGoModule rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ panaeon lom ];
+    mainProgram = "noisetorch";
   };
 }
