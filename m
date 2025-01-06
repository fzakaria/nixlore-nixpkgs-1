From: "myypo" <nikirsmcgl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hardcode the renamed extension files
Date: Mon, 06 Jan 2025 14:48:49 +0000
Message-ID: <371463.patch.5d524ce3764e@nixpkgs.nixlore.dev>
In-Reply-To: <371463@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463/commits/5d524ce3764ea99d218b3d8d42ae14904bed5eae
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
index 7fdd04a4285e..6d64689c0863 100644
--- a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
@@ -26,7 +26,7 @@ buildPgrxExtension rec {
     # https://github.com/pksunkara/pgx_ulid/blob/084778c3e2af08d16ec5ec3ef4e8f345ba0daa33/.github/workflows/release.yml#L81
     # Upgrade scripts should be added later, so we also rename them with wildcard
     # https://github.com/pksunkara/pgx_ulid/issues/49
-    ${util-linux}/bin/rename ${pname} ulid $out/share/postgresql/extension/${pname}*
+    ${util-linux}/bin/rename pgx_ulid ulid $out/share/postgresql/extension/pgx_ulid*
   '';
 
   # pgrx tests try to install the extension into postgresql nix store
