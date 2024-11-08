From: "gkapfham" <gkapfham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.5.57 -> 1.6.30
Date: Fri, 08 Nov 2024 21:30:05 +0000
Message-ID: <349683.c2465780583@nixpkgs.nixlore.dev>
In-Reply-To: <349683@nixpkgs.nixlore.dev>
References: <349683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349683#issuecomment-2465780583
X-GitHub-Login: gkapfham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I know that this has been merged and the branched connected with this PR was closed about 2 hours ago. However, I only had time a few minutes ago to test `quarto` at version 1.6.30 and it does not work for me.

Here is what I see:

```shell
❯ quarto preview
Preparing to preview

ERROR: TypeError: Deno.copy is not a function

Stack trace:
    at SAXParser.parse (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:95972:24)
    at readSitemap (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:96083:18)
    at eventLoopTick (ext:core/01_core.js:175:7)
    at async updateSitemap (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:96038:28)
    at async websitePostRender (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:98864:5)
    at async Object.postRender (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:98830:9)
    at async renderProject (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:85755:13)
    at async serveProject (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:107232:24)
    at async Command.actionHandler (file:///nix/store/1p9xhdnmz13nzalf88i53q6z5l45p070-quarto-1.6.30/bin/quarto.js:107927:9)

❯ quarto --version
1.6.30
```

This is the site on which I am trying to run `quarto`: https://github.com/TeamDevDev/www.developerdevelopment.com

This is my NixOS configuration: https://github.com/gkapfham/nixos

The migration guide for Deno suggests that `copy` should be used from the standard library instead of using the function that is reported as missing. Reference: https://docs.deno.com/runtime/reference/migration_guide/

Is there any other way to make `quarto` work correctly in NixOS unstable? Is there any other diagnostic information that I need to provide?
