From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Tue, 13 May 2025 08:01:55 +0000
Message-ID: <400479.c2875450132@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2875450132
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin the patch referenced above is still working its way through staging next. so I cherry-picked it onto nixos-unstable at this [point](https://github.com/NixOS/nixpkgs/commit/d89fc19e405cb2d55ce7cc114356846a0ee5e956). latest as of 13/05. the above graph shows that the situation has changed in that there is not a dependency on `fcitx5`, however, qt is still getting pulled in. The issue ultimately is that qemu depends on sdl2_image that is now pulling in a barcode scanner (zint) that depends on Qt :) 

@alyssais for reference.
