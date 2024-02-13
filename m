From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Tue, 13 Feb 2024 19:21:14 +0000
Message-ID: <288422.c1942225436@nixpkgs.nixlore.dev>
In-Reply-To: <288422@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#issuecomment-1942225436
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to note that I did have issues with the tests of the criterion package. The build works properly but the tests fail and I am not yet sure why that is.  I had to locally override the version to 0.4.6 in order for them to work.

EDIT:

It seems this is just a small issue with criterion's tests that has been fixed in newer criterion versions.
Criterion itself should still work fine. Ideally, I would like to also update criterion to a suitable version. Unfortunately, this requires 
packaging a few libraries without upstream build-systems and hacking criterion's build system to get around offline builds.
I am in progress of that, but maybe it's worth just disabling criterion's `checkPhase` instead for now ? Another option is to just patch the current criterion with the test fixing commit.

EDIT2:

The tests patch was a single line change so I patched the current criterion version.
