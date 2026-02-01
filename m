From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sun, 01 Feb 2026 11:57:23 +0000
Message-ID: <343210.c3830944000@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3830944000
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@reckenrode](https://github.com/reckenrode) Just trying to package aerospace https://github.com/nikitabobko/AeroSpace with this from your `swift-update-mk2` branch. I'm using `mkSwiftPackage` and putting dependencies in `buildInputs`. I can see that `workspace-state.json` is created, yet nothing is symlinked into `.build/checkouts` and finally this fails as swift seems to be trying to pull the dependencies from their repositories in the nix sandbox (as part of locking the deps?). Is this expected? Probably missing something, as I'm not a `swift` expert ...
> I did a manual `swift package resolve` in a git checkout of Aerospace and didn't spot any major differences between the workspace.jsons (the one from the local checkout and the one created by your new hook).

For applications, they can go in the regular `by-name` hierarchy and use `mkDerivation`. The dependencies are added from `swiftPackages` to `buildInputs` and will be linked into place by the hook. I eventually want to have tooling to make this easier, but everything’s still a WIP, and I don’t want to delay the update for it.

Looking at AeroSpace’s dependencies, you’ll need to add `ISSoundAdditions`, `TOMLKit`, and `HotKey` as packages to `swiftPackages`, then you can add them as `buildInputs` to AeroSpace. Note that this ignores the package’s `Package.resolved`, and that’s intentional.

`swiftPackages` is meant to be like `python3Packages`, which is a curated package set of dependencies that can be used to build packages using Swift. We want to be able to patch and update dependencies (e.g., to fix security vulnerabilities or to fix support in Nixpkgs). Using vendor tarball approaches requires this to be done on a package by package basis whereas using a package set allows this to be done in one place.
