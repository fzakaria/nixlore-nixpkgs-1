From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] fetchFromSourceHut: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:32 +0000
Message-ID: <300286.patch.8e7454bcd10b@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/8e7454bcd10bacba2cbb02a2bf49024f5dba31ae
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be "inherited" by the caller.

Set it to a list so that it can be "expanded".
---
 pkgs/build-support/fetchsourcehut/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchsourcehut/default.nix b/pkgs/build-support/fetchsourcehut/default.nix
index 42d437b3555e..2692bb1e40c7 100644
--- a/pkgs/build-support/fetchsourcehut/default.nix
+++ b/pkgs/build-support/fetchsourcehut/default.nix
@@ -58,5 +58,6 @@ let
 in cases.${fetcher}.fetch cases.${fetcher}.arguments // {
   inherit rev;
   meta.homepage = "${baseUrl}";
+  meta.repository = [ "${baseUrl}" ];
 }
 )
