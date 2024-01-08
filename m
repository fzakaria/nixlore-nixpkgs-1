From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rar: 6.21 -> 6.24
Date: Mon, 08 Jan 2024 21:15:48 +0000
Message-ID: <279608.c1881833376@nixpkgs.nixlore.dev>
In-Reply-To: <279608@nixpkgs.nixlore.dev>
References: <279608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279608#issuecomment-1881833376
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And `update-source-version` from `pkgs.common-updater-scripts` can simplify this hash change process.

I tried to use `update-source-version`, however it seems that it depends on the `stdenv.buildPlatform.system == stdenv.hostPlatform.system`. So in the case of this script that tries to update multiple different systems at the same time, it doesn't work really well (e.g.: the script will fail in `{x86_64,aarch64}-darwin` if run by `x86_64-linux` and vice-versa).

My approach only does evaluation and doesn't need that the running machine is the same as build platform, so I will keep it.

TL;DR: `common-updater-scripts` works better for packages build from source since the same source is used by all platforms, but doesn't work well in this case where each platform has a different `src` (e.g.: repackaged binaries).
