From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_6: 6.4.0 -> 6.5.0
Date: Thu, 14 Mar 2024 07:05:52 +0000
Message-ID: <283480.c1996698901@nixpkgs.nixlore.dev>
In-Reply-To: <283480@nixpkgs.nixlore.dev>
References: <283480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283480#issuecomment-1996698901
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the builds on Darwin aarch64 and x86_64 are failing as follows, respectively:
```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/9jda53vr01g2ma3kp0n46cn4m9s8gsh8-append-initrd-secrets.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/rsjmz848mv48kil2s92vnzy4n7q53rcz-builder.pl.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
What gives? Especially that for the x86_64-darwin build, the error mentions that it actually is an aarch64 machine is quite a bit surprising. But at least this would explain Bazel test failures I have seen before where it would fail because it was looking for a cc-compiler-darwin-aarch64 but the local-config-cc only configured a cc toolchain for x86-64_darwin...
