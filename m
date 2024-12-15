From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 15 Dec 2024 17:56:17 +0000
Message-ID: <365057.c2543979490@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2543979490
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will users suddenly experience this not working as expected in their existing expressions?

Yeah, it'll just not work lol

> 1. Support the old attributes, rewriting them as the new.

Tried as a warning or throw but it was causing stdenv to fail.

> 2. Put assertions in that fire if the old attributes are in use.

This could work, I can easily add in asserts to the platform stuff to make that work.

> 3. (alternatively, emit trace deprecation warnings)

Mentioned earlier, tried this. We'd see like 8 warning every time stdenv is used.

> 4. Catch the case where users supply something invalid. (Currently they can put anything in there, which can be confusing if there is a typo and things don't work as intended).

This is likely the simplest and best solution. Add a few asserts which check to ensure nobody is passing the deprecated attributes.
