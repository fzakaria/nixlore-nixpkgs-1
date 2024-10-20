From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Sun, 20 Oct 2024 08:27:58 +0000
Message-ID: <348639.r2380247366@nixpkgs.nixlore.dev>
In-Reply-To: <348639@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#pullrequestreview-2380247366
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests fail:
```
Running phase: checkPhase
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x48 pc=0x9573e3]

goroutine 1 [running]:
github.com/xo/terminfo.(*Terminfo).Fprintf(...)
        /build/source/vendor/github.com/xo/terminfo/terminfo.go:386
github.com/cfoust/cy/pkg/taro.(*Renderer).RenderAt(0xc00015a960, {0xc00022a630, 0x2, 0x2}, 0x0, 0x0, {0xdb307e, 0xd})
        /build/source/pkg/taro/render.go:35 +0x123
github.com/cfoust/cy/pkg/frames.createPattern({0xdb307d?, 0xa69d2e?}, {0x0, 0x0}, 0x0, 0x0)
        /build/source/pkg/frames/patterns.go:37 +0x1d1
github.com/cfoust/cy/pkg/frames.init()
        /build/source/pkg/frames/patterns.go:67 +0x57
FAIL    github.com/cfoust/cy/cmd/cy     0.005s
FAIL
```
There is also a merge conflict in maintainer-list.nix.
