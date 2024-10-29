From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: add tag `nomysql` and `nopgx` to match upstream
Date: Tue, 29 Oct 2024 10:19:12 +0000
Message-ID: <352068.patch.92fdfd511f74@nixpkgs.nixlore.dev>
In-Reply-To: <352068@nixpkgs.nixlore.dev>
References: <352068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352068/commits/92fdfd511f742476b6954a43c8bdd6f99a4b8e3b
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index d6832d396c77..eaac527e367d 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -36,8 +36,12 @@ buildGoModule {
     "-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"
   ];
 
-  # matches upstream since v2.8.0
-  tags = [ "nobadger" ];
+  # Ref: https://github.com/caddyserver/caddy/blob/master/.goreleaser.yml
+  tags = [
+    "nobadger"
+    "nomysql"
+    "nopgx"
+  ];
 
   nativeBuildInputs = [ installShellFiles ];
 
