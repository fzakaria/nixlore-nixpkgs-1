From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keepassxc on Darwin (`error: use of undeclared identifier 'NSAppearanceNameDarkAqua'`)
Date: Tue, 24 Oct 2023 03:41:27 +0000
Message-ID: <262795.c1776481673@nixpkgs.nixlore.dev>
In-Reply-To: <262795@nixpkgs.nixlore.dev>
References: <262795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262795#issuecomment-1776481673
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you find that out?

By inspecting `NIX_CFLAGS_COMPILE`, which is somehow generated in the same order as `*buildInputs`.

> What would be the purpose of keeping `wrapGAppsHook` on macOS and not add it as a `linux`-only dependency?

If it's not required for `keepassxc` to work on macOS, feel free to create a PR that conditionally removes it.
