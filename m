From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] build-dotnet-module: simplify tmpdir deletion
Date: Fri, 30 Aug 2024 10:38:43 +0000
Message-ID: <338377.patch.d01b4b9b91c4@nixpkgs.nixlore.dev>
In-Reply-To: <338377@nixpkgs.nixlore.dev>
References: <338377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338377/commits/d01b4b9b91c474c8315f2b85b9963fb6ab6aea5c
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for `chmod`.
`rm -rf DIR` succeeds when:
- Some contents of DIR are not writable
- DIR itself is not writable
---
 pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
index 52cbb040e149..23ed6bc196a9 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
@@ -8,7 +8,7 @@ if [[ ${TMPDIR:-} == /run/user/* ]]; then
 fi
 
 tmp=$(mktemp -d)
-trap 'chmod -R +w "$tmp" && rm -fr "$tmp"' EXIT
+trap 'rm -rf "$tmp"' EXIT
 
 HOME=$tmp/.home
 cd "$tmp"
