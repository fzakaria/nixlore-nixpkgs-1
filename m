From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi.packages.sendtokodi: PYTHONPATH is incorrect
Date: Fri, 27 Jun 2025 10:35:24 +0000
Message-ID: <414603.c3012539016@nixpkgs.nixlore.dev>
In-Reply-To: <414603@nixpkgs.nixlore.dev>
References: <414603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414603#issuecomment-3012539016
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not sure what the solution is here 🤔 what do kodi users on other distros do for this addon? how do other kodi users ensure the python requirements of sendtokodi are available on PYTHONPATH without conflicting with existing libraries on PYTHONPATH?

@aanderse I'm not aware of any other distros that provide the `sendtokodi` plugin. And ultimately, the issue is entirely self-created: `sendtokodi` bundles both `yt-dlp` and `youtube-dl`, but due to security concerns we patch out those bundled dependencies and instead use our own version of this dependency. This has the benefit that we avoid code duplication, but you identified one of the downsides.

There are two solutions I can think of from the top of my head:

1. We stop patching out the bundled dependencies.
2. We continue patching, but instead of plugging in the Python dependency via `PYTHON_PATH` we copy the entire package into the `sendtokodi` package.

I think out of these two alternatives, (2) is the better one. We do duplicate the code, but it's always the same as `pkgs.yt-dlp` itself. WDYT?
