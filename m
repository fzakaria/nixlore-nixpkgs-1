From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celeste: fix build on darwin
Date: Sun, 19 May 2024 11:58:13 +0000
Message-ID: <312873.c2119209823@nixpkgs.nixlore.dev>
In-Reply-To: <312873@nixpkgs.nixlore.dev>
References: <312873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312873#issuecomment-2119209823
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda , I managed to get the build to work on `darwin-x86_64`, however now I have a runtime error:
```
dyld[1046]: Library not loaded: librclone.dylib
  Referenced from: <FAC3739B-E687-3918-A6DD-0082426D0A26> /nix/store/iajagvnrzblay0vmfs3nlx5f8pbgfx7j-celeste-0.8.1/bin/.celeste-wrapped
  Reason: tried: 'librclone.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibrclone.dylib' (no such file), 'librclone.dylib' (no such file), '/usr/local/lib/librclone.dylib' (no such file), '/usr/lib/librclone.dylib' (no such file, not in dyld cache), '/Users/elian/NixOS/nixpkgs/librclone.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/Users/elian/NixOS/nixpkgs/librclone.dylib' (no such file), '/Users/elian/NixOS/nixpkgs/librclone.dylib' (no such file), '/usr/local/lib/librclone.dylib' (no such file), '/usr/lib/librclone.dylib' (no such file, not in dyld cache)
fish: Job 1, './result/bin/celeste' terminated by signal SIGABRT (Abort)
```
Would you happen to know about this? Especially since I see there is some patching done for this library, maybe not compatible with `darwin`.
