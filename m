From: "simmsb" <simmsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Sun, 01 Jun 2025 15:16:22 +0000
Message-ID: <395169.c2927410928@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2927410928
X-GitHub-Login: simmsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put together a patch for ld64 which filters RPATHS, allowing libgccjit and Emacs with nativecomp to build and run again:
```patch
From 93a48612a19f83b214012434b4ceb5b4095f832c Mon Sep 17 00:00:00 2001
From: Ben Simms <ben@bensimms.moe>
Date: Sun, 1 Jun 2025 16:53:04 +0200
Subject: [PATCH] Deduplicate RPATH entries

This is required for MacOS 15.4 and above, which rejects loading
libraries with duplicate RPATH entries
---
 src/ld/HeaderAndLoadCommands.hpp | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/src/ld/HeaderAndLoadCommands.hpp b/src/ld/HeaderAndLoadCommands.hpp
index 79ba027..f4281d2 100644
--- a/src/ld/HeaderAndLoadCommands.hpp
+++ b/src/ld/HeaderAndLoadCommands.hpp
@@ -470,7 +470,14 @@ uint64_t HeaderAndLoadCommandsAtom<A>::size() const
 	
 	if ( _hasRPathLoadCommands ) {
 		const std::vector<const char*>& rpaths = _options.rpaths();
+		std::set<std::string> seen;
+
 		for (std::vector<const char*>::const_iterator it = rpaths.begin(); it != rpaths.end(); ++it) {
+			std::string it_(*it);
+			if (seen.find(it_) != std::end(seen))
+				continue;
+			seen.insert(it_);
+
 			sz += alignedSize(sizeof(macho_rpath_command<P>) + strlen(*it) + 1);
 		}
 	}
@@ -579,8 +586,18 @@ uint32_t HeaderAndLoadCommandsAtom<A>::commandsCount() const
 	
 	count += _dylibLoadCommmandsCount;
 
-	count += _options.rpaths().size();
-	
+	{
+		const std::vector<const char*>& rpaths = _options.rpaths();
+		std::set<std::string> seen;
+		for (std::vector<const char*>::const_iterator it = rpaths.begin(); it != rpaths.end(); ++it) {
+			std::string it_(*it);
+			if (seen.find(it_) != std::end(seen))
+				continue;
+			seen.insert(it_);
+			++count;
+		}
+	}
+
 	if ( _hasSubFrameworkLoadCommand )
 		++count;
 	
@@ -1764,7 +1781,15 @@ void HeaderAndLoadCommandsAtom<A>::copyRawContent(uint8_t buffer[]) const
 
 	if ( _hasRPathLoadCommands ) {
 		const std::vector<const char*>& rpaths = _options.rpaths();
+		std::set<std::string> seen;
+
 		for (std::vector<const char*>::const_iterator it = rpaths.begin(); it != rpaths.end(); ++it) {
+			std::string it_(*it);
+			if (seen.find(it_) != std::end(seen))
+				continue;
+
+			seen.insert(it_);
+
 			p = this->copyRPathLoadCommand(p, *it);
 		}
 	}
-- 
2.49.0


```
To use this in an overlay you can use the following:
```nix
  let pkgs' = pkgs.extend (final: prev: {
    ld64 = prev.ld64.overrideAttrs (old: {
      patches = old.patches ++ [./Dedupe-RPATH-entries.patch];
    });
  in pkgs'.emacs
```
Beware, this will cause a recompilation of pretty much everything...

CC @reckenrode I'd open a PR, but it appears the ld64 patches are vendored from one of your repos.
