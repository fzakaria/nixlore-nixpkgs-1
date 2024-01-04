From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: dynamically pick LLVM version
Date: Thu, 04 Jan 2024 11:37:04 +0000
Message-ID: <278678.c1876953621@nixpkgs.nixlore.dev>
In-Reply-To: <278678@nixpkgs.nixlore.dev>
References: <278678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278678#issuecomment-1876953621
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatically binding to the most recent LLVM version is tough. LLVM moves quickly and breaks things from time to time. E.g. LLVM-17 removes a lot of old stuff, but its replacements are not available before LLVM-13. That's why I have not released an LLVM-17 compatible llvm-ffi to Hackagae. That is, I cannot promise that the latest `llvm-ffi` at Hackage always supports the current LLVM major version in Nix. I'd prefer to bump the used LLVM version manually. Sometimes it may need an additional Cabal flag to set in `llvm-ffi`.
