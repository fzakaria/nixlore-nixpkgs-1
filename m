From: "Evgeny Zemtsov" <eugene.zemtsov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Allow overriding duplicates in DLL dependencies at dotnet-sdk-setup-hook.sh
Date: Mon, 13 Jan 2025 15:55:24 +0000
Message-ID: <373492.patch.096a99cceb44@nixpkgs.nixlore.dev>
In-Reply-To: <373492@nixpkgs.nixlore.dev>
References: <373492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373492/commits/096a99cceb44b8040f848df25dda2b66ef18da44
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a user sets runtime a identifier, as for example:
```
<RuntimeIdentifiers>linux-x64;win-x64</RuntimeIdentifiers>
```

nuget-to-json command creates a lock file containing entries with runtime packages. This is great, but fails during the nuget cache construction, since `dotnet-sdk.packages` is already in the nugetCache.

A simple solution to that problem is to override a simlink to what any of the entries as far as we get the same dll multiple times.
---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index 76f8734d4e12..f03e81849936 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -23,7 +23,7 @@ _linkPackages() {
         for x in "$src"/*/*; do
             dir=$dest/$(basename "$(dirname "$x")")
             mkdir -p "$dir"
-            ln -s "$x" "$dir"/
+            ln -sf "$x" "$dir"/
         done
     )
 }
