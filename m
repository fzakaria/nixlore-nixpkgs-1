From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust build support doesn't use `NIX_LDFLAGS` in link flags
Date: Fri, 30 Aug 2024 08:28:32 +0000
Message-ID: <326944.c2320478784@nixpkgs.nixlore.dev>
In-Reply-To: <326944@nixpkgs.nixlore.dev>
References: <326944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326944#issuecomment-2320478784
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cosmic ones use dlopen so they require the no-as-needed flag to have the libraries added even without any symbol reference.

What I have observed is that with Rust nightly even referenced symbols will not have rpath set properly. I guess what I see is a different bug with similar symptom.
