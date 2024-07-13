From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 21:16:34 +0000
Message-ID: <307880.c2227105432@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2227105432
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @corngood This PR includes a follow up to #326703. dwarfdump is being added to darwin.binutils, so I have updated the .NET build to drop the special handling of dwarfdump.
> 
> The change looks good, but `dwarfdump` needs to be the LLVM version, not the libdwarf version. I think that's probably the case, but I wanted to double-check. I would do it myself, but it will take quite a long time to build even just binutils.

darwin.binutils only links from LLVM or cctools. The version of `dwarfdump` in darwin.binutils is the LLVM version since cctools does not provide it (and LLVM versions of everything are preferred when possible and available).
