From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacedrive: fix darwin binary symlink
Date: Sun, 12 Jan 2025 19:50:33 +0000
Message-ID: <373271.patch.2435407d78b0@nixpkgs.nixlore.dev>
In-Reply-To: <373271@nixpkgs.nixlore.dev>
References: <373271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373271/commits/2435407d78b00df53900335a3f1bba2fb2b104c1
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacedrive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
index fb1e74801f9c..5f35e09d2598 100644
--- a/pkgs/by-name/sp/spacedrive/package.nix
+++ b/pkgs/by-name/sp/spacedrive/package.nix
@@ -79,7 +79,7 @@ if stdenv.hostPlatform.isDarwin then
       mkdir -p "$out/Applications/Spacedrive.app"
       cp -r . "$out/Applications/Spacedrive.app"
       mkdir -p "$out/bin"
-      ln -s "$out/Applications/Spacedrive.app/Contents/MacOS/Spacedrive" "$out/bin/spacedrive"
+      ln -s "$out/Applications/Spacedrive.app/Contents/MacOS/sd-desktop" "$out/bin/spacedrive"
 
       runHook postInstall
     '';
