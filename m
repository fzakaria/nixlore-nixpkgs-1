From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: add dev and lib outputs to prevent cross comp issues
Date: Mon, 05 Aug 2024 20:10:15 +0000
Message-ID: <330065.c2269831942@nixpkgs.nixlore.dev>
In-Reply-To: <330065@nixpkgs.nixlore.dev>
References: <330065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330065#issuecomment-2269831942
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says commit 9b7f1a3913168bc9b9c070dbc9720dad1d06b49c `glslang: add dev and lib outputs to prevent cross comp issues` broke the build of `glslang` on `staging`:

```
$ nix build --no-link -f. -L glslang
...
glslang> evaling implicit 'postFixup' string hook
glslang> ln: failed to create symbolic link '/nix/store/vcfi5x5cdlxhfc69p7sp9g2l3q6cvb7w-glslang-14.3.0-dev/bin/glslangValidator': No such file or directory
```

What environment did you manage to get it to build?
