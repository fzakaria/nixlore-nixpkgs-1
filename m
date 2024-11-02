From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Sat, 02 Nov 2024 23:09:37 +0000
Message-ID: <353078.c2453220697@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2453220697
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is never any reason to specify plain `apple-sdk` as a dependency; it is implicit in all builds. The 11.3 PR will rebuild every single package, so there is no concern there. Just add whatever is required for full functionality. I see no availability conditionals or SDK checks in PortAudio so it probably needs no SDK dependency at all. Since it depends on Qt, however, it will inherit the macOS 12 SDK anyway.

Grepping for `__builtin_available` in the MuseScore repository turns up a few `__builtin_available(macOS 11.0, *)` results, so it wants `apple-sdk_11`.
