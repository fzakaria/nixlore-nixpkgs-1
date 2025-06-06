From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 20:41:19 +0000
Message-ID: <414472.c2950746148@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#issuecomment-2950746148
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay i just checked, i also missed the fact ibus has quite the long gtk dep chain.
In light of that, we shouldn't drop zenity tbh. Dropping tray from SDL2 is valid, and *maybe* making zenity an override flag for when we do drop it might be valid - but disabling it by default is too much for no real gain.
The libdecor thingy can also help in general, but that too won't drop gtk from sdl. So trying to do the zenity thing is probably not a good idea.
