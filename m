From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Tue, 06 May 2025 01:01:33 +0000
Message-ID: <403252.c2852875569@nixpkgs.nixlore.dev>
In-Reply-To: <403252@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#issuecomment-2852875569
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this to work with my neovim setup. I call `require("peek").open()` and my browser opens with a blank page that says `Not Found`. The issue is that the value `Deno.mainModule` is expected to be `public/main.bundle.js`, not `app/src/main.ts`.

https://docs.deno.com/api/deno/~/Deno.mainModule

The server cannot locate the `index.html` required to load the page:

```ts
      const webview = new Deno.Command('deno', {
        cwd: dirname(fromFileUrl(Deno.mainModule)),
        args: [
          'run',
          '--quiet',
          '--allow-read',
          '--allow-write',
          '--allow-env',
          '--allow-net',
          '--allow-ffi',
          '--unstable',
          '--no-check',
          'webview.js',
          `--url=${new URL('index.html', Deno.mainModule).href}`,
          `--theme=${__args['theme']}`,
          `--serverUrl=${serverUrl}`,
        ],
        stdin: 'null',
      });
```

```ts
  async function findFile(url: string) {
    const path = new URL(url).pathname.replace(/^\//, '') || 'index.html';
    for (const base of [Deno.mainModule, 'file:']) {
      const openUrl = new URL(path, base)
      try {
        return await Deno.open(openUrl);
      } catch (_) { /**/ }
    }
  }
```
But beyond that issue, I don't get how this is going to work because the build step is still missing?
