From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2pdfopt: fix build against mupdf >= 1.26.0
Date: Mon, 07 Jul 2025 09:22:41 +0000
Message-ID: <418215.c3044147210@nixpkgs.nixlore.dev>
In-Reply-To: <418215@nixpkgs.nixlore.dev>
References: <418215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418215#issuecomment-3044147210
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be honest here, I think we should drop the package.
I don't know if you're actually using it, or like me just saw the build failure and thought it a fun challenge to try and fix. If you are using it I would welcome it if you would add yourself to the maintainers as a commitment to keep the package working.

Even still, and especially if you're also just fixing it because you can, I'd argue that the package just doesn't work well in nixpkgs. k2pdfopts release mode is just incompatible with the way things work here.
Most optional dependencies don't work at all, the ones that do break with each new release, making us add ever more increasing workarounds to keep the package compiling, unsure if it even works correctly or if we might have introduced any bugs with our back and forth patching. I think the point where we have to introduce patches for our patches is when we might have to admit defeat.
