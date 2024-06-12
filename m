From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `rerun` binary from `rerun-sdk` fail to start the standalone viewer and the web viewer
Date: Wed, 12 Jun 2024 17:44:01 +0000
Message-ID: <319165.c2163590345@nixpkgs.nixlore.dev>
In-Reply-To: <319165@nixpkgs.nixlore.dev>
References: <319165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319165#issuecomment-2163590345
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The web-viewer error message rerun was not compiled with the 'web_viewer' feature seems to suggest this is not about X

As I already suggested, the `--web-viewer` issue must be independent of the standalone mode. The `--web-viewer` is disabled because that's how `maturin` built the project. You need to figure out how to pass the extra `--feature` options through to make it work.

The standalone app must be breaking because of something like  X/Wayland/GL/Vulkan. The standalone app works fine for me on wayland with intel integrated graphics. Why don't you start by describing your set-up and by running `LD_DEBUG=libs rerun` (no `--web-viewer`)
