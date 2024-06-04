From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] authelia: postPatch openapi.yml
Date: Tue, 04 Jun 2024 10:52:55 +0000
Message-ID: <317164.patch.fd821851a917@nixpkgs.nixlore.dev>
In-Reply-To: <317164@nixpkgs.nixlore.dev>
References: <317164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317164/commits/fd821851a91712c7fc9eff3782deebc9fdc5e3b5
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
index fcde2aea451e..326b72003dc6 100644
--- a/pkgs/servers/authelia/default.nix
+++ b/pkgs/servers/authelia/default.nix
@@ -9,7 +9,9 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  ## FIXME: add swagger-ui https://github.com/authelia/authelia/blob/master/cmd/authelia-scripts/cmd/build.go#L148
   postPatch = ''
+    cp -r api internal/server/public_html
     cp -r ${web}/share/authelia-web/* internal/server/public_html
   '';
 
