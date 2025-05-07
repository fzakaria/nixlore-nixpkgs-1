From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: mark broken on darwin
Date: Wed, 07 May 2025 15:18:54 +0000
Message-ID: <404952.patch.fc87c77bc774@nixpkgs.nixlore.dev>
In-Reply-To: <404952@nixpkgs.nixlore.dev>
References: <404952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404952/commits/fc87c77bc774a35a6c73bddafa52d786dbb9747d
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index e32871b6a40d..f0c003ab801b 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -146,6 +146,7 @@ buildGoModule rec {
     homepage = "https://tinygo.org/";
     description = "Go compiler for small places";
     license = licenses.bsd3;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [
       Madouura
       muscaln
