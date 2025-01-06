From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Mon, 06 Jan 2025 14:03:22 +0000
Message-ID: <371189.c2573177202@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#issuecomment-2573177202
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw I'm not 100% sure `electron:node_headers` gets build by `electron:electron_dist_zip` but I saw the header file location mentioned in the ninja build file, so I'm hoping it does.
> Though it wouldn't hurt us if we explicitly added `electron:node_headers` to the buildTargets list.

Unfortunately, no:

```bash
  inflating: /nix/store/ilby2fi0rni4h347l6lja69jcs78ga8a-electron-unwrapped-33.3.0/libexec/electron/locales/bg.pak
  inflating: /nix/store/ilby2fi0rni4h347l6lja69jcs78ga8a-electron-unwrapped-33.3.0/libexec/electron/libvk_swiftshader.so
  inflating: /nix/store/ilby2fi0rni4h347l6lja69jcs78ga8a-electron-unwrapped-33.3.0/libexec/electron/locales/gu.pak
cp: cannot stat 'out/Release/gen/node_headers.tar.gz': No such file or directory
error: builder for '/nix/store/i4w0kfgz6d22pk89krjyyf2chmhwz95c-electron-unwrapped-33.3.0.drv' failed with exit code 1
```

And just like the previous `make tar-headers` approach, the `.tar` this produces isn't reproducible, as it embeds the current time and has likely nondeterministic file ordering.

I need some more time to look into this, but I agree with the change itself: Having the headers as output as part of the main build instead of another derivation.

Thank you for your time so far :)
