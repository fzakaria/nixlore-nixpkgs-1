From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lanzaboote-tool: init at 0.3.0
Date: Sat, 28 Oct 2023 19:50:21 +0000
Message-ID: <263712.c1783908240@nixpkgs.nixlore.dev>
In-Reply-To: <263712@nixpkgs.nixlore.dev>
References: <263712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263712#issuecomment-1783908240
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests fail on aarch64-linux. Should we just mark it as a bad platform for now to get this merged?

I adopted rather an allow-list than a block-list because every other architecture won't work with lanzaboote for now.
In the future, we should adopt the `badPlatforms = [ lib.systems.inspect.patterns.hasEfi ];` mechanism, in my opinon.

So we filter out any platform that is not known to possess UEFI for that specific variant of the lanzatool which will anyway be UEFI-only.
