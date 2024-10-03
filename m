From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Thu, 03 Oct 2024 21:41:42 +0000
Message-ID: <325318.c2392390013@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2392390013
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stub-ld on an x86_64 system builds a stub loader for i686 as well. That means it depends on the i686 versions of stdenv, as well as unixtools.xxd. If you use an overlay that alters those in such a way that they don't work on i686, then failure is expected.

Rather than packages being built for the "wrong" system, they're being built for multiple systems, and the i686 case is failing, I believe.

To verify, you can try setting `environment.ldso32 = null;`. That will lose you the 32bit stub, but also avoid building any i686 versions of packages as a result of stub-ld. Take note, however, that stub-ld isn't the only thing in nixos that will depend on i686 packages. Steam, other FHS packages, and wine, I think, do so as well.
