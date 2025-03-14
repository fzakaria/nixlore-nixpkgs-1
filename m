From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2tv-lite: fix `meta.mainProgram`
Date: Fri, 14 Mar 2025 06:01:16 +0000
Message-ID: <389739.patch.33fb33247e9f@nixpkgs.nixlore.dev>
In-Reply-To: <389739@nixpkgs.nixlore.dev>
References: <389739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389739/commits/33fb33247e9f5ebe542d42bfe5452736557c1352
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this expression is used for two toplevel packages: `go2tv` and
`go2tv-lite`; the executable name varies appropriately.
---
 pkgs/applications/video/go2tv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/go2tv/default.nix b/pkgs/applications/video/go2tv/default.nix
index 31db3085cee8..77bf7cfb8517 100644
--- a/pkgs/applications/video/go2tv/default.nix
+++ b/pkgs/applications/video/go2tv/default.nix
@@ -63,6 +63,6 @@ buildGoModule rec {
     changelog = "https://github.com/alexballas/go2tv/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ gdamjan ];
-    mainProgram = "go2tv";
+    mainProgram = pname;
   };
 }
