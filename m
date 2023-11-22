From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 18:34:48 +0000
Message-ID: <269104.c1823279119@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1823279119
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now this is starting to make a bit more sense. Thanks for taking a look. So I guess when attempting to dlopen libGL before, it was working because Cairo was already pulling it in via GTK and so dlopen didn't need to resolve it. But now, libGLESv2 (presumably a build of ANGLE or something?) is trying to dlopen it, but it doesn't link to libGL directly, and so its _own_ ELF RUNPATH is missing the libGL store path.

I guess this can be fixed by manually bashing libGL into the RUNPATH, though I wonder if maybe it'd be better at this point to just add it to the `LD_LIBRARY_PATH` of the wrapper and call it a day, assuming that does it. Otherwise, I bet it could be annoying to get it working for all of the other things that override the Chromium derivation. Not sure what everyone thinks though. I am clearly not the most knowledgeable person to be trying to fix this.
