From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: switch elfutils in for abandoned libelf
Date: Fri, 01 Mar 2024 16:52:54 +0000
Message-ID: <292250.c1973535607@nixpkgs.nixlore.dev>
In-Reply-To: <292250@nixpkgs.nixlore.dev>
References: <292250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292250#issuecomment-1973535607
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder... has anyone looked into _why_ it was in the steam env? I thought it was about _binary_ compatibility with some stuff and this changes SONAME of the lib, so **if** it was about more than mesa, I expect it would break now.

@vcunat: I did, yeah. https://github.com/NixOS/nixpkgs/pull/114024 (specifically https://github.com/NixOS/nixpkgs/commit/cd29b6ff97e6bf95e537ed425fce8f0b2a92a493) was when it was introduced, and it says nothing except "steam: add mesa dependencies for pressure-vessel"... which I took as the indication that it was the mesa dependency that motivated the addition.

`(lib.getLib elfutils)` -- which resolves to `elfutils` -- was added by @SuperSandro2000 in https://github.com/NixOS/nixpkgs/pull/216972, specifically https://github.com/NixOS/nixpkgs/commit/a62d444697933940052260f1fe86ace6df52c14b.

There's likely a better way to concoct these environments, one that doesn't involve this kind of action at a distance and fear about app compat... but I'm on a different mission. 🙂
