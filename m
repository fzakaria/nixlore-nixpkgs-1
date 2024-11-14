From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Thu, 14 Nov 2024 03:12:09 +0000
Message-ID: <355557.c2475324014@nixpkgs.nixlore.dev>
In-Reply-To: <355557@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#issuecomment-2475324014
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry friends. I rolled back the commit marking Darwin as bad and renamed the one removing the explicit darwin import. If gtk-layer-shell ever works on Darwin, this should start working. (Unlikely, but weirder things have happened.)

That's not what that commit does. By default, every derivation is available to every platform and contains the darwin internals to try building it. We'd be back where we were before. If you're interested in continuing this, I'd suggest just removing the linux conditional for buildInputs and set `platforms = lib.platforms.linux;` and moving on since I doubt upstream intends to actually support macos ever.
