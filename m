From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.nix.tests.simpleUefiSystemdBoot`
Date: Thu, 26 Jun 2025 21:04:32 +0000
Message-ID: <420203.c3010027693@nixpkgs.nixlore.dev>
In-Reply-To: <420203@nixpkgs.nixlore.dev>
References: <420203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420203#issuecomment-3010027693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I'd try:
1. Lower the `memorySize`. This probably fails on 64 bit.
2. Lower the `memorySize` for 32-bit only. It has smaller pointers and smaller ints by default, so we can expect it to be more memory efficient.
3. Change the VM host platform to 64-bit. I assume a 64-bit VM host can allocate closer to the 4GB limit, or even provide something like PAE. (The code checks the _guest_ `hostPlatform.is32bit` though, but I assume that may be wrong. `virtualisation.host.pkgs` didn't always exist.)
