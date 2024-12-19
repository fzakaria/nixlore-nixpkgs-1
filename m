From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver.fetch-deps crashes
Date: Thu, 19 Dec 2024 10:19:58 +0000
Message-ID: <366372.c2553335220@nixpkgs.nixlore.dev>
In-Reply-To: <366372@nixpkgs.nixlore.dev>
References: <366372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366372#issuecomment-2553335220
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the following on master "fixes" this issue:
```diff
diff --git a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
index 809f5c4b26d8..c65b666d9d9f 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
@@ -1,5 +1,5 @@
 # shellcheck shell=bash
-set -euo pipefail
+set -eo pipefail
 
 export PATH="@binPath@:$PATH"
```

I guess `wrapGAppsHook3` script needs to handle undefined variables in a better way.
