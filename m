From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-nix: Don't compress connection to index
Date: Mon, 06 May 2024 00:53:04 +0000
Message-ID: <309413.patch.ab64a15e3505@nixpkgs.nixlore.dev>
In-Reply-To: <309413@nixpkgs.nixlore.dev>
References: <309413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309413/commits/ab64a15e35050bdfc0297443a91018d510cdab43
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 5 May 2024, the NuGet API is returning brotli-compressed data
which hits a bug in curl 8.7.1 and causes nuget-to-nix to fail.

Just disable compression, the index JSON is only about 9KiB.
---
 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 2754bfc32d7b..f46fdcfc39e0 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -34,7 +34,7 @@ for index in "${sources[@]}"; do
     remote_sources+=($index)
 
     base_address=$(
-    curl --compressed --netrc -fsL "$index" | \
+    curl --netrc -fsL "$index" | \
       jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')
     if [[ ! "$base_address" == */ ]]; then
       base_address="$base_address/"
