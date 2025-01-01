From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Wed, 01 Jan 2025 05:56:31 +0000
Message-ID: <369631.c2566862109@nixpkgs.nixlore.dev>
In-Reply-To: <369631@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#issuecomment-2566862109
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This regresses #355051

Fixed



> I'm surprised you could cross compile chip at all. The list of python dependencies mixes build and runtime dependencies. Also TIL about genricClosure, thanks.

Hm, not sure. At least it does build now. We can still push more fixes later in case it doesn't work in practice. I don't use matter as of now.

Another weird thing is, when evaluating chip for a cross system, it takes very long and uses around 50GB or ram. I had to enable zram in order to build it. I wonder if such performance impact is expected because of cross, or if this has to do with this manual dependency juggling going on here.
I was hoping introducing `genericClosure` would fix the performance here, but it only improved it a little bit.
