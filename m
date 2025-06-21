From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: landrun (aarch64-linux)
Date: Sat, 21 Jun 2025 07:10:14 +0000
Message-ID: <418645.c2993384310@nixpkgs.nixlore.dev>
In-Reply-To: <418645@nixpkgs.nixlore.dev>
References: <418645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418645#issuecomment-2993384310
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nevermind, this is an upstream issue. `ld-linux-*.so` is a direct library path and therefore the linked snippet skips adding it to library paths.

https://github.com/Zouuup/landrun/blob/v0.1.15/cmd/landrun/main.go#L28-L31
