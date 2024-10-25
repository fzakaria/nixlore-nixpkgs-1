From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use 1.82.0 binary to bootstrap rustc 1.82.0
Date: Fri, 25 Oct 2024 16:24:07 +0000
Message-ID: <351028.c2438257327@nixpkgs.nixlore.dev>
In-Reply-To: <351028@nixpkgs.nixlore.dev>
References: <351028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438257327
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2017, our usual flow for bootstrapping the compiler was different, so it could have been much rockier, and it has always been touchy on 32-bit.

Nowadays, for development purposes, we build the standard library with the last beta version. From release to release, that means "the last version". This was easier to standardize on, and have everyone reuse it. Then we build the compiler with the beta + new library. Then it builds its own library again to complete its sysroot.

Then, after building the compiler with the beta, there is another build with the new compiler. In many cases there are no practical differences.
