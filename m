From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 10 Nov 2024 01:50:09 +0000
Message-ID: <354755.c2466543373@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-2466543373
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how great of a fix this is. `--query-driver` doesn't actually do anything all that special, it's only a glob that acts as a whitelist for which programs clangd is allowed to execute to find the appropriate headers. For example, mine is set to `**`, meaning *all* paths are allowed, because I only work on projects that I trust. Anyways, my point is that changing behavior depending on the existence of that flag is not ideal, IMO.

My question is: why do we even need the wrapper's shenanigans in the first place? clangd is very good at finding out about system headers and compiler's resource directories given just a `compile_commands.json` - why do we need anything else? Is the goal for the wrapped package to still find nixos's system headers when a `compile_commands.json` isn't found? If that's the case I'd prefer just dropping support for that entirely and instead document the fact that nixpkg's clangd will only properly work when given a valid `compile_commands.json`, which is already required anyways when working with third-party libraries and/or custom compile options such as C++ version, etc.

EDIT: Forgot to mention, the fix did work.
