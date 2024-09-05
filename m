From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Thu, 05 Sep 2024 21:29:25 +0000
Message-ID: <334969.c2332660069@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2332660069
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor Would it make more sense for this change to be made to `patchelf` itself to perhaps add a `--quiet` option, or to do it here?

I can see arguments both for and against that. Maybe discuss with patchelf maintainers?

> You can see my shell implementation here https://github.com/pdietl/nixpkgs/tree/remove-patchelf-wrong-elf-type

Looks good to me. The only thing is, I wonder if spawning two(?) more processes per "isELF" is considered too expensive? I assume the existing isELF is written using only bash built-ins due to their speed? Timing the builds of some packages before/after the fancy isELF would be nice.
