From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Tue, 06 May 2025 01:42:02 +0000
Message-ID: <403252.c2852990898@nixpkgs.nixlore.dev>
In-Reply-To: <403252@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#issuecomment-2852990898
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't get this to work with my neovim setup. I call `require("peek").open()` and my browser opens with a blank page that says `Not Found`.

Thanks for testing!

> The issue is that the value `Deno.mainModule` is expected to be `public/main.bundle.js`, not `app/src/main.ts`.

Am I understanding that the only issue is the URL is relative to `app/src` instead of `public`?

I would've expected the index.html file to be in `/tmp` or something 🤔

> But beyond that issue, I don't get how this is going to work because the build step is still missing?

Is building actually necessary? Does it do anything beyond converting the typescript to javascript?

I don't see how we'll get a solution for building without something like https://github.com/NixOS/nixpkgs/pull/358252. I guess, as it's only one dependency, we could fetch _that_ dependency manually and trick `deno` into thinking it's cached?

Personally, I'm unfamiliar with this plugin, and deno more generally.
