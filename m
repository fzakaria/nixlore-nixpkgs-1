From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Mon, 28 Apr 2025 11:55:18 +0000
Message-ID: <400479.c2835002650@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2835002650
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @alyssais you are correct. it seems that with the latest additions to include SDL3. Qt is now pulled into projects where it was previously not expected.

The above graph was created with nixgraph against one of our targets with the following command:

`
nix run github:tiiuae/sbomnix#nixgraph -- .#nixosConfigurations.nvidia-jetson-orin-agx-debug-from-x86_64.pkgs.sdl3 --depth 100 --buildtime --inverse="qtsvg" --colorize="qtsvg"
`

in the previous nixpkgs [pin](https://github.com/NixOS/nixpkgs/commit/2631b0b7abcea6e640ce31cd78ea58910d31e650) SDL2. It seems to have been introduced with the linking of the [sdl3](https://github.com/NixOS/nixpkgs/pull/384531) into the pkgs.
