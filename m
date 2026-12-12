From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: use mold over ld.gold
Date: Sat, 12 Dec 2026 16:18:48 +0000
Message-ID: <600559.c7655415272@nixpkgs.nixlore.dev>
In-Reply-To: <600559@nixpkgs.nixlore.dev>
References: <600559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600559#issuecomment-7655415272
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212161848.Bftl4S2eenTG0QN7sqDeFLXWRvRjx8EXkG6H3N9xQlM@z>

> my understanding is that `kodi` will fallback and no change is actually _required_ here

Yep, though I wanted to try and make sure nothing is using gold before [removing it](https://github.com/NixOS/nixpkgs/pull/597660) to get ahead of any breakages.

> how did you validate this?

After building, I launched `./bin/kodi` and accessed a few menus

> does cross compilation work?

I didn't test cross-compilation

> isn't there anything else required here... like a `stdenvAdapter` or something? 🤔

That's only needed if the package doesn't have any custom linker logic. The adapter is used to set `mold` as the platform linker.

> i think we should do a little bit of application and addon testing first... just in case - are you able to test this?

Sounds good. I'm not able to do any extensive application testing, but there's no rush to merge this as I assume my "drop gold" PR will take another few weeks to review anyways. Or feel free to test the `ld.bfd` build (on https://github.com/NixOS/nixpkgs/pull/597660)
