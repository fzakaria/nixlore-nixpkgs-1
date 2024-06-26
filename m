From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pythonPackages.cffi on x86_64-darwin
Date: Wed, 26 Jun 2024 09:57:53 +0000
Message-ID: <322191.c2191293216@nixpkgs.nixlore.dev>
In-Reply-To: <322191@nixpkgs.nixlore.dev>
References: <322191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322191#issuecomment-2191293216
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I got it.
Instead of the patch in the commit above, pulling in this commit as a patch for all compilers fixes the issue:
https://github.com/python-cffi/cffi/commit/39bdab23615a83c1001ed822f974ae52020201ba

I don't really get why the patch that disables the warning doesn't work, but this commit just fixes why the warning is even raised.
This will be included in 1.17.0.
