From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtas: 1.4.5 -> 1.4.6
Date: Fri, 04 Jul 2025 19:10:29 +0000
Message-ID: <325049.c3037086276@nixpkgs.nixlore.dev>
In-Reply-To: <325049@nixpkgs.nixlore.dev>
References: <325049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325049#issuecomment-3037086276
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `undefined symbol: SDL_Log`

Try applying https://github.com/clementgallet/libTAS/commit/779ff0fb0f3accfc62949680d85ecf96b28d18ef as a patch to get around this.

Additionally, you may encounter an `Could not import symbol XIGetSelectedEvents` error, presumably when running libTAS through X11 (which you should do to be able to capture input.) libTAS seems to now depend on `libXi.so.6`, which is packaged as `xorg.libXi` in nixpkgs. So to fix that, make sure libTAS can find the lib. What I did is add a `LD_LIBRARY_PATH` environment variable to the postFixup script:

```
postFixup = ''
  wrapProgram $out/bin/libTAS \
  ...
  --suffix LD_LIBRARY_PATH : ${
    lib.makeLibraryPath [
      xorg.libXi
    ]
  } \
  ...
```

If you'd like, I can make a PR to apply both fixes & bump libtas to 1.4.6.
