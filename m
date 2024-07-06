From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:55:19 +0000
Message-ID: <307880.c2211665438@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2211665438
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just going over ld64. have a few questions inline. will the bootstrap tools need to be updated as i thought i read the the linker will not be in binutils attribute.

The bootstrap tools were updated in https://github.com/NixOS/nixpkgs/pull/324579 to use darwin.binutils-unwrapped, which still contains the linker even after this change. ld64 was dropped from cctools because it’s not actually part of cctools. I also expect cctools to continue to be updated while ld64 is left at 951.9 (due to Apple’s switching to ld-prime).
