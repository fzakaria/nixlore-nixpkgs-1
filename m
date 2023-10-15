From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] janet: 1.31 -> 1.32.1
Date: Sun, 15 Oct 2023 07:20:05 +0000
Message-ID: <261147.rc1359799857@nixpkgs.nixlore.dev>
In-Reply-To: <261147.patch.39c060e64a49@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev> <261147.patch.39c060e64a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147#discussion_r1359799857
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -29,11 +36,26 @@ stdenv.mkDerivation rec {
>      $out/bin/janet -e '(+ 1 2 3)'
>    '';

```suggestion
  # Tests require binding to local addresses for listening sockets.
  __darwinAllowLocalNetworking = true;
```
This should fix the darwin test failure
```
Starting suite /private/tmp/nix-build-janet-1.32.0.drv-0/source/build/../test/suite-ev.janet...
error: Socket is not connected
  in net/write [src/core/net.c] on line 893
  in <anonymous> [/private/tmp/nix-build-janet-1.32.0.drv-0/source/build/../test/suite-ev.janet] on line 200, column 7
  in test-echo [/private/tmp/nix-build-janet-1.32.0.drv-0/source/build/../test/suite-ev.janet] on line 199, column 5
  in _while [/private/tmp/nix-build-janet-1.32.0.drv-0/source/build/../test/suite-ev.janet] on line 204, column 3
  in _thunk [/private/tmp/nix-build-janet-1.32.0.drv-0/source/build/../test/suite-ev.janet] (tailcall) on line 183, column 1
```
