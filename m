From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-dotnet-module: reintroduce tmpdir fix
Date: Fri, 30 Aug 2024 10:38:42 +0000
Message-ID: <338377.patch.7db358b0ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <338377@nixpkgs.nixlore.dev>
References: <338377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338377/commits/7db358b0ac7a460ede7fe828cc7c4b790361a8da
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reintroduce patch a98e52085584d806bd80ab203c7b75c4e361f522 that
was removed in d3ca5027fabc6f3c8df7849fcbb7afaa3903c17b.
---
 .../build-support/dotnet/build-dotnet-module/fetch-deps.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
index c8d428240621..52cbb040e149 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
@@ -1,5 +1,12 @@
 set -e
 
+if [[ ${TMPDIR:-} == /run/user/* ]]; then
+    # /run/user is usually a tmpfs in RAM, which may be too small
+    # to store all downloaded dotnet packages
+    # `TMPDIR` is used by `mktemp` below.
+    unset TMPDIR
+fi
+
 tmp=$(mktemp -d)
 trap 'chmod -R +w "$tmp" && rm -fr "$tmp"' EXIT
 
