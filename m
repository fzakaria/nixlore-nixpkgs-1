From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailmanPackages.python.pkgs.hiredis: fix override
Date: Fri, 17 Jan 2025 15:08:34 +0000
Message-ID: <374572.patch.b681022ae8df@nixpkgs.nixlore.dev>
In-Reply-To: <374572@nixpkgs.nixlore.dev>
References: <374572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374572/commits/b681022ae8df3d55cab0b3318d19dd87caf8a163
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).

Fixes: 0cd04d30366f ("treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`")
---
 pkgs/servers/mail/mailman/python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index e107bd0bcea8..dc7601afa8da 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -24,7 +24,7 @@ lib.fix (self: python3.override {
       hiredis = super.hiredis.overrideAttrs (new: { src, ... }: {
         version = "3.1.0";
         src = src.override {
-          rev = "refs/tags/v${new.version}";
+          tag = new.version;
           hash = "sha256-ID5OJdARd2N2GYEpcYOpxenpZlhWnWr5fAClAgqEgGg=";
         };
       });
