From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject` using wrong PHP package?
Date: Tue, 17 Oct 2023 09:07:38 +0000
Message-ID: <261500.c1765994625@nixpkgs.nixlore.dev>
In-Reply-To: <261500@nixpkgs.nixlore.dev>
References: <261500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261500#issuecomment-1765994625
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the source of the confusion.

1. Your `vendorHash` was right. My mistake.
2. OK
3. OK

The problem with is in your `buildPhase`. You're basically calling the `php` derivation introduced on [`default.nix` - line 15](https://github.com/NixOS/nixpkgs/blob/6d84d21ffd30986ff180cdbf87aba41433369d98/pkgs/build-support/php/hooks/default.nix#L15).
I'm pretty sure that those `php` needs to be removed from line 15 and line 22 (@etu : what's your point of view on this?)

Removing those `php` derivation from the hooks - or providing the same as the one calling `buildComposerProject` would be a better option here.

So basically, the builder was using the proper PHP version, but the phases were using the wrong `php` one from the hooks.
