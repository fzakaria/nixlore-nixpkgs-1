From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Wed, 15 Jan 2025 18:32:49 +0000
Message-ID: <373790.c2593671606@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2593671606
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the `meson-python` build system has some strange configurations... using the default `meson` build system with `stdenv.mkDerivation` is producing a successful build!

Bubblejail is actually older than `meson-python`. I used to ship my own byte code compiler until meson gained that functionality.

> This is, in fact, a problem. I'll have to patch the generated executables to use `/usr/bin/env python3`

I originally wanted to use the `/usr/bin/env python3` but the issue is I need to pass the `-O` flags to Python or it won't run in optimized mode and use the byte code. The GNU and FreeBSD `env` actually supports the `-S` flag can pass multiple arguments to the  command but it does not look like busybox supports it.

You probably should also use the `-S` to set the proper optimization level for Python. `#!/usr/bin/env -S python3 -{{ PYTHON_SHEBANG_SHORT_OPTS }}`

https://github.com/igo95862/bubblejail/blob/047d1b8108016e3846aafea92671f0f881845126/templates/bubblejail_launch_base.py.jinja#L1
