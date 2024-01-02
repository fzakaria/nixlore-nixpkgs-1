From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.5.2 -> 0.5.4
Date: Tue, 02 Jan 2024 21:43:21 +0000
Message-ID: <278352.c1874602834@nixpkgs.nixlore.dev>
In-Reply-To: <278352@nixpkgs.nixlore.dev>
References: <278352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278352#issuecomment-1874602834
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure seems to be due to `xvfb-run`

```
error: builder for '/nix/store/qk1jw0aqvz735gzqpwhp02z23xjgcc41-zathura-0.5.4.drv' failed with exit code 1;
       last 10 log lines:
       > Program msginit found: YES (/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/bin/msginit)
       > Program msgmerge found: YES (/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/bin/msgmerge)
       > Program xgettext found: YES (/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/bin/xgettext)
       > Program sphinx-build found: YES (/nix/store/bk1hmcb7jh1xjrbqg76qswqswir2wclw-python3.11-sphinx-7.2.6/bin/sphinx-build)
       > Run-time dependency check found: YES 0.15.2
       > Program xvfb-run found: NO
       >
       > tests/meson.build:37:9: ERROR: Program 'xvfb-run' not found or not executable
```

Note that zathura currently fails to build on Darwin. See: https://github.com/NixOS/nixpkgs/issues/274276
