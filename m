From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Wed, 27 Mar 2024 15:14:36 +0000
Message-ID: <293032.c2023028778@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#issuecomment-2023028778
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hraban, I've updated this PR, so that it builds from source on aarch64, but installs the binary from the pkg on x86_64.
If the changes proposed in this PR are rebased onto the current master then the build fails on aarch64 with:

```sh
# …
  Running phase: buildPhase
  build flags: -j 10 -c release
  TSCUtility/Triple.swift:215: Fatal error: Failed to parse target info (malformed).
  Raw compiler output:
  /nix/store/ff01ibi2wmq4bnrrf17kgzxxnmw5l95l-swiftpm-5.8/nix-support/setup-hook: line 2: 70969 Trace/BP  T trap: 5       TERM=dumb swift-build "${flagsArray[@]}"
```

Does this sound familiar to anyone is there a fix available?
