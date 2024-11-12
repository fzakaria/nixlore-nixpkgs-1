From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Tue, 12 Nov 2024 21:34:28 +0000
Message-ID: <355486.c2471630549@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2471630549
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to explain the issue a bit more. The Darwin stdenv includes `xcrun` now. However, in dev shells, there is a problem when running system binaries. `/usr/bin/git` is a stub that invokes `xcrun git`. `xcrun` in nixpkgs checks `PATH` for `git`, which it will find in `/usr/bin`, which causes an infinite recursion when it invokes `xcrun git` again.

The original fix for that issue was to ignore `/usr/bin`, but that causes issues like this and https://github.com/NixOS/nixpkgs/issues/353875. https://github.com/NixOS/nixpkgs/pull/353893 changes the approach to fall back to the system toolchain when `/usr/bin` is in the `PATH`, allowing `/usr/bin/git` to work as expected.
