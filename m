From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Wed, 12 Jun 2024 13:28:12 +0000
Message-ID: <319061.c2163012494@nixpkgs.nixlore.dev>
In-Reply-To: <319061@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#issuecomment-2163012494
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Commit message suggestion: `neovide: add darwin app`
> 
> I assume it's acceptable to amend and force push to change the commit message? LMK what my alternative are otherwise.

@triarius It is, ideally for this kind of update there should be two commits:

- `maintainer: add NAME`
- `neovide: add darwin build` (or platform, as long as it makes sense)

Something else to keep in mind when producing macOS apps derivations (happened to me recently with #318047 and #318535 ).

- if you already have icons, no-codesigning to do, you're good to go

- If you need to convert PNGs to `icns`,  you can pull in `libicns` and use `png2icons` to create a `icns` bundle (+ `imagemagick` if you need to do resizing)

- If you need codesigning (ad-hoc only I presume), you can pull in `darwin.sigtool`, that gives you an alternative `codesign` tool to do so

In your case, I think you only need to `wrapProgram` the final executable inside to app bundle so it can find the `neovim` executable.
