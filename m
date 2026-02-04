From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Wed, 04 Feb 2026 06:25:59 +0000
Message-ID: <343210.c3845605575@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3845605575
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the swift toolchain successfully builds again for me. Swiftpm is still trying to fetch things, though. I'll have a look at what might be causing this. Current assumption is that it somehow thinks that the package as fetched by `fetchSpmDeps` doesn't match what it expects. I can see a lot of git calls in the debug outputs that try to validate hashs.
```
       > debug: [DependencyResolver] derived 'antlr4' requirement '4.13.1'
       > debug: git -C /nix/var/nix/builds/nix-build-aerospace-0.20.0-Beta.drv-1/b/source/.build/repositories/antlr4-a9dfaf68 rev-parse --git-dir
       > Fetching https://github.com/antlr/antlr4
```
