From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter v0.25.3 (with `webUISupport` enabled)
Date: Fri, 23 May 2025 16:34:42 +0000
Message-ID: <409511.c2905052176@nixpkgs.nixlore.dev>
In-Reply-To: <409511@nixpkgs.nixlore.dev>
References: <409511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409511#issuecomment-2905052176
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it seems that the `EM_CACHE` environment variable isn't applying?
> 
> https://github.com/emscripten-core/emscripten/blob/ad45783681d2d6d665cc6f05abaf4ce44a378e2a/docs/emcc.txt#L471-L473

It _is_ applied. To clarify, what I mean is that when `EM_CACHE` is set, emcc will first populate the cache by copying the contents of `${emscripten}/share/emscripten/cache` in the Nix store to `EM_CACHE`. ~~This includes the permission bits, which are set to readonly. Then it tries to update the cache in `EM_CACHE`, which fails because the files in the copy have readonly permission.~~

~~Note that the permission bits are copied because the Python function `shutil.copytree` (indicated in the build log) does so by default.~~

Edit: see the emscripten bug report below for a more accurate description of the cause.
