From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Fri, 12 Apr 2024 13:21:07 +0000
Message-ID: <298662.c2051752011@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2051752011
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot about this. I did some more investigating. It seems that `eid-mw` [uses C++ exceptions to handle when things are not found during configuration lookups](https://github.com/Fedict/eid-mw/blob/e1251a881e4536feb08abf37089a8ebfed412676/cardcomm/pkcs11/src/common/configuration.cpp#L233). What I can't figure out though, is why the exceptions are not getting caught (at least, that's what the stack trace leads me to believe).
