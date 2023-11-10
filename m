From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goModule: allow passing in NIX_GIT_SSL_CAINFO
Date: Fri, 10 Nov 2023 10:58:00 +0000
Message-ID: <266643.patch.d5d023866b2d@nixpkgs.nixlore.dev>
In-Reply-To: <266643@nixpkgs.nixlore.dev>
References: <266643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266643/commits/d5d023866b2dad3d463105b41a2b82e535f30abb
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 09b43063fb96..6e6e6144281b 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -81,6 +81,7 @@ let
       "GIT_PROXY_COMMAND"
       "SOCKS_SERVER"
       "GOPROXY"
+      "NIX_GIT_SSL_CAINFO"
     ];
 
     configurePhase = args.modConfigurePhase or ''
@@ -106,6 +107,8 @@ let
         exit 10
       fi
 
+      export GIT_SSL_CAINFO=''${NIX_GIT_SSL_CAINFO:-$GIT_SSL_CAINFO}
+
       ${if proxyVendor then ''
         mkdir -p "''${GOPATH}/pkg/mod/cache/download"
         go mod download
