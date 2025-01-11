From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update vfsMappings
Date: Sat, 11 Jan 2025 18:27:04 +0000
Message-ID: <373000.patch.d6d11de2b41a@nixpkgs.nixlore.dev>
In-Reply-To: <373000@nixpkgs.nixlore.dev>
References: <373000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373000/commits/d6d11de2b41a7e8b1ac33d73d731cd4ac4326b1c
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listmonk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index abf1e8c3f5c0..4ad86a19552b 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -26,10 +26,12 @@ buildGoModule rec {
   # Run stuffbin to stuff the frontend and the static in the binary.
   postFixup =
     let
+      # See https://github.com/knadh/listmonk/blob/c87715628d8400a9c8ab20369dfadf8ae25afe5e/Makefile#L23-L28
       vfsMappings = [
         "config.toml.sample"
         "schema.sql"
         "queries.sql"
+        "permissions.json"
         "static/public:/public"
         "static/email-templates"
         "${passthru.frontend}:/admin"
