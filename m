From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] sudo-rs: switch to fetchCargoVendor to facilitate the cherry-picks
Date: Thu, 15 May 2025 23:11:55 +0000
Message-ID: <407471.patch.270e105f8caa@nixpkgs.nixlore.dev>
In-Reply-To: <407471@nixpkgs.nixlore.dev>
References: <407471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407471/commits/270e105f8caa8ebbd5152ba10fb4a208b82b2fe9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo-rs/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index 17a7b4744fa2..5622aa275749 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -20,7 +20,8 @@ rustPlatform.buildRustPackage rec {
     rev = "v${version}";
     hash = "sha256-aXKkEdg44AJTcaGyllQmyUON3Z+irIatz06/l0cbi+E=";
   };
-  cargoHash = "sha256-laTcGi2pwc9uWjum03PviyakVMmjijKgxfIPjIpoRy8=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-q81thjNDGF+7zARThrPhS1gnJIJ1lnwmCyOYngjjkKk=";
 
   nativeBuildInputs = [
     installShellFiles
