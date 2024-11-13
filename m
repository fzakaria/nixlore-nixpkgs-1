From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Wed, 13 Nov 2024 16:27:26 +0000
Message-ID: <352579.c2474112010@nixpkgs.nixlore.dev>
In-Reply-To: <352579@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#issuecomment-2474112010
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Oh darwin again. Could you tell me why darwin fails because it succeed in ofborg.

Network issues apparently:
```
Running phase: checkPhase
panic: No free port found between 34000 and 34000

goroutine 1 [running]:
github.com/andreaskoch/allmark/common/ports.GetFreePort({0x102509079, 0x4}, {{0x14000102120, 0x10, 0x10}, 0x84cf, {0x0, 0x0}})
        /private/tmp/nix-build-allmark-0.10.0.drv-1/source/common/ports/ports.go:36 +0x108
github.com/andreaskoch/allmark/common/config.(*TCPBinding).AssignFreePort(0x1400012c280)
        /private/tmp/nix-build-allmark-0.10.0.drv-1/source/common/config/config.go:255 +0xa0
github.com/andreaskoch/allmark/common/config.init.0()
        /private/tmp/nix-build-allmark-0.10.0.drv-1/source/common/config/config.go:89 +0x12c
FAIL    github.com/andreaskoch/allmark/common/config    0.184s
FAIL
```

Consider adding `__darwinAllowLocalNetworking = true;`
