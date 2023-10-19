From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Thu, 19 Oct 2023 07:47:08 +0000
Message-ID: <261857.c1770250991@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1770250991
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is something that lives outside of the lifecycle of generations; in other words, you cannot use the generations menu to go back to a previously working generation, when things break.

> “But the bootloader has that problem too!” might be your first instinct. It's true. But it's also the boundary at which NixOS operates. Anything that runs prior to or the bootloader depends on outside of the lifecycle of generations is a no-go zone. And the bootloader is managed only because of the implicit requirements of it existing for the lifecycle of generations to even be a thing.

I would like to see this communicated more clearly to the user at the very least. I assume this information is buried in the documentation somewhere, but I generally expected that if something is an option in a NixOS module, that a change will actually get applied.

As it is, I get a warning that `boot.loader.raspberryPi` is going to be removed, but I think it is equally important to warn that changing the relevant options to conform to the modern way of doing things will not actually get you to the desired state (unlike in virtually every other case in NixOS?).
