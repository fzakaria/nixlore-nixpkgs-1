From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: postPatch openapi.yml
Date: Tue, 18 Jun 2024 00:14:46 +0000
Message-ID: <320645.patch.9e4c3f6f0bce@nixpkgs.nixlore.dev>
In-Reply-To: <320645@nixpkgs.nixlore.dev>
References: <320645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320645/commits/9e4c3f6f0bcea2f3e779973670c2b340783508dd
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
index 9fe2d1350c93..8509d035aefe 100644
--- a/pkgs/servers/authelia/default.nix
+++ b/pkgs/servers/authelia/default.nix
@@ -9,7 +9,9 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  ## FIXME: add swagger-ui https://github.com/authelia/authelia/blob/master/cmd/authelia-scripts/cmd/build.go#L148
   postPatch = ''
+    cp -r api internal/server/public_html
     cp -r ${web}/share/authelia-web/* internal/server/public_html
   '';
 
