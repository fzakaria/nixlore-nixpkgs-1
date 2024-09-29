From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-secdump: mark as Linux-only
Date: Sun, 29 Sep 2024 19:48:20 +0000
Message-ID: <345349.patch.48b7647cb6a3@nixpkgs.nixlore.dev>
In-Reply-To: <345349@nixpkgs.nixlore.dev>
References: <345349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345349/commits/48b7647cb6a328af7b85dd66bc4249ff6797a936
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The go-smb dependency has OS-specific source files without a darwin-specific one
---
 pkgs/by-name/go/go-secdump/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/go-secdump/package.nix b/pkgs/by-name/go/go-secdump/package.nix
index 13c073def1bf..5b92d9920489 100644
--- a/pkgs/by-name/go/go-secdump/package.nix
+++ b/pkgs/by-name/go/go-secdump/package.nix
@@ -29,5 +29,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "go-secdump";
+    platforms = lib.platforms.linux;
   };
 }
