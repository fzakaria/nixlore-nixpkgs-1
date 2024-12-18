From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] addNugetDeps.fetch-deps: remove `set -u`
Date: Wed, 18 Dec 2024 19:28:20 +0000
Message-ID: <366269.patch.23b51627c56d@nixpkgs.nixlore.dev>
In-Reply-To: <366269@nixpkgs.nixlore.dev>
References: <366269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366269/commits/23b51627c56d73a07e4abe4fae26ef1a128b6cfe
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was causing issues with other hooks and things used in the build for packages so I opted to remove it as it wasn't there to start with.
---
 pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
index 809f5c4b26d8..9bef944b4bd7 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
@@ -1,5 +1,5 @@
 # shellcheck shell=bash
-set -euo pipefail
+set -e
 
 export PATH="@binPath@:$PATH"
 
