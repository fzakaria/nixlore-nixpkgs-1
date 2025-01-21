From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 11:17:35 +0000
Message-ID: <374524.c2604440224@nixpkgs.nixlore.dev>
In-Reply-To: <374524@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#issuecomment-2604440224
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so:

```
$ ./result/bin/geteduroam-gui
pkg-config, failed with: exec: "pkg-config": executable file not found in $PATH and stderr:
panic: Path for library: cairo not found. Please set the path to this library shared object file manually with env variable: PUREGOTK_CAIRO_PATH or PUREGOTK_LIB_FOLDER. Or make sure pkg-config is setup correctly

goroutine 1 [running]:
github.com/jwijenbergh/puregotk/internal/core.GetPath({0xbfae39, 0x5})
        github.com/jwijenbergh/puregotk@v0.0.0-20240527152221-b010cb9a4ca8/internal/core/core.go:169 +0x2ab
github.com/jwijenbergh/puregotk/v4/cairo.init.0()
        github.com/jwijenbergh/puregotk@v0.0.0-20240527152221-b010cb9a4ca8/v4/cairo/main.go:554 +0x1f
```

This is coming from this go library: https://pkg.go.dev/github.com/jwijenbergh/puregotk#readme-library-loading

EDIT: I guess I'll set `PUREGOTK_LIB_FOLDER` as the library instructs to
