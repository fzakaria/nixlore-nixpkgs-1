From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 22 Dec 2024 08:49:28 +0000
Message-ID: <303849.c2558381156@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2558381156
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a difference on ccb185ad547c8c735cbbfe1cf6b33bf3d4f23d3d:

```
$ nix eval --system x86_64-linux -f . pkgsCross.aarch64-multiplatform.pkgsStatic.hello
«derivation /nix/store/6m5pmwdbw6y8zlk3kkdf0k8ln6kkp23g-hello-static-aarch64-unknown-linux-musl-2.12.1.drv»

$ nix eval --system x86_64-linux -f . pkgsStatic.pkgsCross.aarch64-multiplatform.hello
«derivation /nix/store/l8gjyp3x83s3hffn2dikj6xkalg7hxzb-hello-static-aarch64-unknown-linux-gnu-2.12.1.drv»
```

It seems the libc switch to musl is getting lost, though the -static marker is still present on the package name.
