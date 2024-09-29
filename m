From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudlens: fix darwin build
Date: Sun, 29 Sep 2024 19:35:35 +0000
Message-ID: <345347.patch.dce718aa83a5@nixpkgs.nixlore.dev>
In-Reply-To: <345347@nixpkgs.nixlore.dev>
References: <345347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345347/commits/dce718aa83a51aef01310366b101e367de9f8bf4
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlens/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudlens/package.nix b/pkgs/by-name/cl/cloudlens/package.nix
index 9fbda0466749..677b9acf0051 100644
--- a/pkgs/by-name/cl/cloudlens/package.nix
+++ b/pkgs/by-name/cl/cloudlens/package.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , autoPatchelfHook
 , xclip
-,
+, stdenv
 }:
 
 buildGoModule rec {
@@ -27,7 +27,7 @@ buildGoModule rec {
     "-X=github.com/one2nc/cloudlens/cmd.date=1970-01-01T00:00:00Z"
   ];
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
   buildInputs = [ xclip ];
 
