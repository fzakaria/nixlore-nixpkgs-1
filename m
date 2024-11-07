From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] apple-sdk: propagate the `libutil` library
Date: Thu, 07 Nov 2024 00:50:07 +0000
Message-ID: <353873.c2461096814@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873#issuecomment-2461096814
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that everything touched here builds (except `macvim` as stated previously, but I’m pretty sure it’s not likely to be the one package in the whole tree that actually needs this, especially given that it has since had changes to depend *less* on Nix stuff).

@reckenrode There are now no users of `darwin.libutil` that don’t use `lib.getLib`, because everything uses `<util.h>` on macOS and various BSDs. Are we sure we want to install the `<libutil.h>` header in that package at all? In any case, the only explicit user outside of the SDK is now `libuv`, which has to build with the bootstrap SDK. Let me know if you think I’ve handled it appropriately there or if there’s something nicer we could do.
