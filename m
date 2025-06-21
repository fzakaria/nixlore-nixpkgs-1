From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix cross compilation
Date: Sat, 21 Jun 2025 15:36:46 +0000
Message-ID: <418646.r2947798826@nixpkgs.nixlore.dev>
In-Reply-To: <418646@nixpkgs.nixlore.dev>
References: <418646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418646#pullrequestreview-2947798826
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The reason that installation fails when cross compiling is that it tries to install `test/*.bmp` when inside the `build` directory in `postInstall` but that dir is only copied there during `checkPhase`. This can be fixed by replacing `test/*.bmp` with `../test/*.bmp`.
