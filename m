From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: 4.38.2 -> 4.53.4
Date: Tue, 17 Jun 2025 12:12:42 +0000
Message-ID: <417403.r2935407779@nixpkgs.nixlore.dev>
In-Reply-To: <417403@nixpkgs.nixlore.dev>
References: <417403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417403#pullrequestreview-2935407779
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good. Tested on `aarch64-darwin` with following commands:
```sh
$ nix run nixpkgs#nixpkgs-review pr 417403
$ xcode-select -p
/nix/store/i7m8av0nxj79z857bnjwcp0cvfry4bp5-Xcode.app/Contents/Developer
$ ~/.cache/nixpkgs-review/pr-417403/results/tuist-aarch64-darwin/bin/tuist version
4.53.4
$ mkdir TuistTest
$ cat >TuistTest/Project.swift <<EOF
import ProjectDescription
let project = Project(name: "Test", targets: [])
EOF
$  ~/.cache/nixpkgs-review/pr-417403/results/tuist-aarch64-darwin/bin/tuist generate --no-open --path TuistTest
Loading and constructing the graph
It might take a while if the cache is empty
Using cache binaries for the following targets: 
Generating workspace Test.xcworkspace
Generating project Test
Total time taken: 0.718s


✔ Success 
  Project generated. 
$ ls -1a TuistTest/
.
..
Project.swift
Test.xcodeproj
Test.xcworkspace
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417403`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tuist

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
