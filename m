From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Wed, 09 Oct 2024 21:21:30 +0000
Message-ID: <342188.c2403450783@nixpkgs.nixlore.dev>
In-Reply-To: <342188@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#issuecomment-2403450783
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking on how to "extend" this correctly.

Usually, SDL packages need to be put in both buildInputs and nativeBuildInputs, especially with strictDeps set as true.

This way, a `config.sdl = true;` should come with something filling both *lists at the same time.

However
- I don't know if splicing will break (no one does)
- I am unable to remember if buildInputs receive either `pkgs.sdl` or  `buildPackages.sdl`...
