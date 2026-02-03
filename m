From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Tue, 03 Feb 2026 03:21:13 +0000
Message-ID: <343210.c3838817072@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3838817072
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfiz You can try packaging `antlr4` and adding it.

However, I’m currently working on dropping `mkSwiftPackage` in favor of vendoring the dependencies (except for those needed to build the Swift toolchain). I pushed an updated branch with it. It hasn’t finished building, but it should work.

Similar to `fetchCargoVendor`, you use `fetchSwiftPMDeps`. It uses the `Package.resolved` in the repo by default. You can see an example in [swift-docc](https://github.com/reckenrode/nixpkgs/blob/d0709d75ab55170ee708404a25e5dc4a876b0f63/pkgs/by-name/sw/swiftPackages/by-name/sw/swift-docc/package.nix).

The reason for dropping the previous approach and not trying to use prebuilts is I’ve found trying to fight how Swift wants to do things to be an incredible time suck. Getting the stdlib building separately took way too long (and it’s probably going to need some work for Linux). I want to get this done rather than trying to invent a new way of vendoring sources in Nixpkgs.
