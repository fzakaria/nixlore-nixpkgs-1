From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkdt: 0.7.0 -> 0.9.0
Date: Tue, 22 Oct 2024 05:19:57 +0000
Message-ID: <349979.c2428281186@nixpkgs.nixlore.dev>
In-Reply-To: <349979@nixpkgs.nixlore.dev>
References: <349979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349979#issuecomment-2428281186
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you say "both binaries start" do you mean vkdt and vkdt-cli?

Exactly. I also tested out the `vkdt-wayland` package which seems to be automatically created.

> My other question is can we use the Cargo.lock file in src/pipe/modules/i-raw/rawloader-c/Cargo.lock [seen here](https://github.com/hanatos/vkdt/blob/master/src/pipe/modules/i-raw/rawloader-c/Cargo.lock) or is that lock file not sufficient?

I tried using the commited `Cargo.lock` with [`fetchCargoTarball`], but that did not work due to the git dependency. Therefore, I switched to `importCargoLock`, but that requires the `Cargo.lock` in `nixpkgs`, as far as I can tell.

[`fetchCargoTarball`]: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#vendoring-of-dependencies-vendoring-of-dependencies
