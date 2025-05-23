From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter v0.25.3 (with `webUISupport` enabled)
Date: Fri, 23 May 2025 00:05:11 +0000
Message-ID: <409511.c2902892762@nixpkgs.nixlore.dev>
In-Reply-To: <409511@nixpkgs.nixlore.dev>
References: <409511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409511#issuecomment-2902892762
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe what is happening is that even though the `EM_CACHE` is set to a local folder, the emcc script is copying all of the permission bits to the local folder. ~~Hence, we get a permission denied error since the files are readonly, but emcc is attempting to write to the cache.~~ (Edit: see the emscripten bug report below for a more accurate description of the cause.)

In a local overlay, I managed to work around this by changing the `preBuild` to manually copy the cache and update the permissions.
```
final.tree-sitter.override {
  webUISupport = true;
}).overrideAttrs {
  preBuild = ''
    export EM_CACHE=$(pwd)/.emscriptencache
    cp -r "${final.emscripten}/share/emscripten/cache" "$EM_CACHE"
    chmod u+rwX -R "$EM_CACHE"
    cargo run --package xtask -- build-wasm --debug
  '';
};

```
