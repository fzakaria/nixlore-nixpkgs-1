From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Thu, 16 Jan 2025 14:10:38 +0000
Message-ID: <373493.c2595829662@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2595829662
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to enable it for just that build, i.e. with

`nix build .#legacyPackages.x86_64-darwin.vfkit --option sandbox true -L`

And once you got it build, it's in the store and the (input-based) hash won't change while you build the rest of your closure with podman and all without the sandbox.

(to be clear: that's still just a workaround, i just lack time and skills to debug this quickly on darwin atm)
