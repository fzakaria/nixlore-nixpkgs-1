From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify the current, breaking, Keyd module & configs
Date: Mon, 29 Jan 2024 19:08:08 +0000
Message-ID: <284797.c1915382231@nixpkgs.nixlore.dev>
In-Reply-To: <284797@nixpkgs.nixlore.dev>
References: <284797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284797#issuecomment-1915382231
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While showing as a maintainer for the package, I have never really used it to any great extent. Bit of background: I was looking for a remapper and keyd was one of the ones I tried, so I had it packaged locally. Somebody else mentioned needing it and it was merged to nixpkgs. In the mean time I decided on `evscript' instead which does what I need.

There was (and is) a push to move away from `extraConfig' to a proper structured format instead (typically via `settings') as outlined in RFC42, but it of course has to be a step up in usability in order to make sense.

The easiest way to solve this is to add a `configFile' option that takes priority over `settings' which allows you to generate it any way you see fit *and* isn’t a breaking change, but ideally that would come from/through the module maintainer. That could also be backported to 23.11 as it seems to be in a broken state currently.

Subsequently, we should then see how we properly handle this module going forward.
