From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.config.allowUnfree = true` noop after rebuild when `nix.channel.enable = false`
Date: Sun, 08 Dec 2024 11:36:12 +0000
Message-ID: <356209.c2525675000@nixpkgs.nixlore.dev>
In-Reply-To: <356209@nixpkgs.nixlore.dev>
References: <356209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356209#issuecomment-2525675000
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it applies to the built system?

It seems that you don't just want to apply it to the system, but to all the other things as well.
This is generally not something that Nix lets you do, because letting local (or otherwise circumstantial) configuration affect the evaluation or build would lead to different results, i.e. not be reproducible.
Granted, a mere fail/succeed preference like this seems harmless, but in order to avoid abuse of impure features like `builtins.getEnv`, it was disabled for flake-based commands.
