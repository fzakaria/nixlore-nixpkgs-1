From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Mon, 17 Nov 2025 03:37:49 +0000
Message-ID: <364796.c3539823256@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#issuecomment-3539823256
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for merging! I'm attempting to use this package from nixpkgs now but it seems to have some issue finding the standard headers. Has someone seen this before - I'll dig in if not.

Also wondering why it didn't seem to be a problem at the PR stage.

`nix run nixpkgs#redumper`

`nix log /nix/store/pryfcs2y844ybmhka3hf5h5j6cfyc4w6-redumper-657.drv`
```
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/206] Scanning /build/source/analyzers/analyzer.ixx for CXX dependencies
FAILED: [code=1] CMakeFiles/redumper.dir/analyzers/analyzer.ixx.o.ddi
"/nix/store/lqid6cx4881bgyqryajikxlv66509zj4-clang-tools-21.1.2/bin/clang-scan-deps" -format=p1689 -- /nix/stor>
Error while scanning dependencies for /build/source/analyzers/analyzer.ixx:
/build/source/analyzers/analyzer.ixx:2:10: fatal error: 'cstdint' file not found
```
