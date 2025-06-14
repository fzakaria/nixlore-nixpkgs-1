From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] fix capset issue
Date: Sat, 14 Jun 2025 02:01:12 +0000
Message-ID: <416571.patch.29149ba72e82@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/29149ba72e828fe51f60ca0a1d062deb4ec58b6c
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxy-ns/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index 80d2c2e1ae4e..6b32be1d931c 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -23,6 +23,7 @@ let
       "-buildvcs=false"
       #"-trimpath" added by default by buildGoModule
     ];
+    env.CGO_ENABLED = 0;
     /*
       postInstall = ''
         mkdir -p $out/etc/proxy-ns
