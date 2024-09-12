From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app-unwrapped: refactor and use pnpm hooks
Date: Thu, 12 Sep 2024 08:34:57 +0000
Message-ID: <341085.c2345630720@nixpkgs.nixlore.dev>
In-Reply-To: <341085@nixpkgs.nixlore.dev>
References: <341085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341085#issuecomment-2345630720
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the other refactors here
> 
>     * I'm not sure why we would switch to `mkDerivation`
>       
>       * The only real benefit is with improved overriding, but I don't think that's worth the cost of us reconstructing parts of `buildRustPackage`
>       * It will be mostly moot after [cargo-tauri.hook: init #335751](https://github.com/NixOS/nixpkgs/pull/335751), which is meant to work alongside `rustPlatform` to easily control build profiles, flags, cross compilation, etc.
> 
>     * The way bundles are generated is a lot more naive in regards to platform support
>       
>       * Currently it's much easier to add more platforms in an attrset rather than constantly adding on to an `if .. else if` chain
>       * Will also be moot after [cargo-tauri.hook: init #335751](https://github.com/NixOS/nixpkgs/pull/335751)

Ah, thanks, didn't know about that PR. Great to hear that it exists.
I'll probably close this PR then.
