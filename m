From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odamex: missing desktop files
Date: Sun, 24 Nov 2024 22:52:59 +0000
Message-ID: <330272.c2496302874@nixpkgs.nixlore.dev>
In-Reply-To: <330272@nixpkgs.nixlore.dev>
References: <330272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330272#issuecomment-2496302874
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there might be an issue with `copyDesktopItems` as I've experienced missing desktop files for my [Cura AppImage wrapper package](https://github.com/kjkent/nyx/blob/d79c92af549245dea5e7b03034d479834646de28/pkg/cura.nix). (edit: ofc, it might just be me being dumb)

I forked nixpkgs and tried [changing the copyDesktopItems script a bit](https://github.com/kjkent/nixpkgs/commit/1f09412ae6e3dff5b3cb8c10759206a74170fc66) (primarily just changing `${!outputBin}` to `$out`), but no luck. If I use `makeDesktopItem` and [copy the .desktop file over manually](https://github.com/kjkent/nyx/blob/e615ccac71f9613d3a735f1c812be000f43bddcc/pkg/cura.nix) (with `extraInstallCommands` inside `appimageTools.wrapType2`), then it works.
