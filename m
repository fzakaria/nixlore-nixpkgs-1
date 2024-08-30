From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] build-dotnet-module: name tmpdir
Date: Fri, 30 Aug 2024 10:38:44 +0000
Message-ID: <338377.patch.65293680d66a@nixpkgs.nixlore.dev>
In-Reply-To: <338377@nixpkgs.nixlore.dev>
References: <338377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338377/commits/65293680d66a1bfad0247735d163af441b1b9c4a
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for debugging.
---
 pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
index 23ed6bc196a9..e3c1c2ebb85b 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
@@ -7,7 +7,7 @@ if [[ ${TMPDIR:-} == /run/user/* ]]; then
     unset TMPDIR
 fi
 
-tmp=$(mktemp -d)
+tmp=$(mktemp -dt "dotnet-deps.XXXXX")
 trap 'rm -rf "$tmp"' EXIT
 
 HOME=$tmp/.home
