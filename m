From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.11.7212 -> 6.4.6.1370
Date: Sat, 29 Mar 2025 11:34:20 +0000
Message-ID: <393649.c2763310426@nixpkgs.nixlore.dev>
In-Reply-To: <393649@nixpkgs.nixlore.dev>
References: <393649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2763310426
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*sigh*  I played around a bit with the new version and made some quick observations:

*   `$out/bin/zoom`, which starts `ZoomLauncher`, just prints a lot of `X` on stdout and exits.  That's probably the reason why the automated test fails.
*   The actual zoom binary `$out/opt/zoom/zoom` works fine (probably after adding `$out/opt/zoom/Qt/lib` or others to `LD_LIBARAY_PATH` -- I don't remember exactly).  We might consider just bypassing the `ZoomLauncher`, but I haven't tried whether this breaks anything (e.g. SSO via browser).
*   `ZoomLauncher` still fails (with those `X`'es on stdout) if it is started with the same elf interpreter trick that I employed for the actual zoom binary in https://github.com/NixOS/nixpkgs/pull/381281 .
*   `ZoomLauncher` starts OK if it is started inside a `buildFHSenv` with all those libaraies added to the environment.

I will further look into this, but it might take some time (maybe a week or even more...).  If I manage to prepare a solution for the new version, I'll try to take into account [these suggestions](https://github.com/NixOS/nixpkgs/pull/381281#pullrequestreview-2618440109).
