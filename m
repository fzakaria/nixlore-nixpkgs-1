From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 19:41:54 +0000
Message-ID: <272340.c1845992536@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1845992536
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that OVMFFull is exactly OVMFSecure on non-x86 systems BTW.

I think on non-x86 systems OVMFFull is OVMFSecure + httpSupport.

I did a grep through nixpkgs and the only reference to OVMFFull is the `quickemu` package.  I suspect changing OVMFFull->OVMFSecure in that package would work fine for Linux and Windows guests--I've been effectively running OVMFSecure for a year already--but I have no idea if removing csmSupport or httpSupport would in any way break quickemu's support for macOS/BSD/etc.
