From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefect: fix build This adds the whenever missing dependency and fixes build I'm not sure why this wasn't caught by the ryantm build script when the update was made
Date: Sat, 21 Jun 2025 16:43:54 +0000
Message-ID: <418794.patch.b181066893ca@nixpkgs.nixlore.dev>
In-Reply-To: <418794@nixpkgs.nixlore.dev>
References: <418794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418794/commits/b181066893ca5221cc765cba413416f86cd21097
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prefect/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index 752b6d9f8baf..31ae575004a0 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -86,6 +86,7 @@ python3Packages.buildPythonApplication rec {
       ujson
       uvicorn
       websockets
+      whenever
       uv
     ]
     ++ sqlalchemy.optional-dependencies.asyncio
