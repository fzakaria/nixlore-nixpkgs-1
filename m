From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: version 0.39.1 fails to build on aarch64-darwin (Darwin with Home-Manager)
Date: Sat, 08 Mar 2025 18:27:45 +0000
Message-ID: <388020.c2708432623@nixpkgs.nixlore.dev>
In-Reply-To: <388020@nixpkgs.nixlore.dev>
References: <388020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388020#issuecomment-2708432623
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_This might be user error but not 100% sure..._

In my configuration I have a number of environment variables set that call commands/binaries on the system like cat, proc, etc.

E.g. MAKEFLAGS is set as an environment variable set in my configuration by calling `nproc`

```
MAKEFLAGS = "$MAKEFLAGS -j$(($(nproc)-1))";
```

When I back-out/remove all the environment variables that call a program/binary on the system - I have quite a few - kitty builds and installs with no problem.
