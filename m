From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Mon, 13 May 2024 23:17:42 +0000
Message-ID: <293417.c2108972939@nixpkgs.nixlore.dev>
In-Reply-To: <293417@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#issuecomment-2108972939
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the inochi logs, the errors are earlier.
```
Error: constructor `inochi2d.core.nodes.Node.this` is not accessible from module `composite`
...
Error: constructor `inochi2d.core.nodes.Node.this` is not accessible from module `drivers`
Error: constructor `inochi2d.core.nodes.drivers.Driver.this` is not accessible from module `simplephysics`
```

These errors are results of this being fixed: https://issues.dlang.org/show_bug.cgi?id=24387 in `dmd`, which is in the `ldc` release.

I also sent this info to the inochi devs.
