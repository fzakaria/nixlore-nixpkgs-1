From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Mon, 24 Jun 2024 00:50:57 +0000
Message-ID: <320122.c2185396923@nixpkgs.nixlore.dev>
In-Reply-To: <320122@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#issuecomment-2185396923
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I've encountered a roadblock, the build fails when trying to compile Metal shaders, as that would require host's tools, `Xcode` and `xcrun`.

What's the best / ideal way forward here? Here's four potential approaches:

1) Expose hosts tool. Using tools on the host would be tricky, i.e. it will depend on the host having Xcode installed - lot of impurity.
2) Patching the app so the shaders are not compiled, just copied over, but then I would have to change the Metal pipeline, so those are compiled at runtime instead. Not impossible but this would be highly time consuming. Also we don't know for how long this will work and might require constant maintenance over time.
3) Fetch the binary dist from Github regardless, and copy over the pre-compiled `*.metallib` files to the final app bundle - not ideal, but it should work.
4) We could just stick to the binary distribution as a temporary solution, and think how to bring Metal shader compiling into the packaging pipeline, so other derivations can benefit from it too, and revisit this at a later stage.

Pinging also @NixOS/darwin-maintainers, any advice would be greatly appreciated.
