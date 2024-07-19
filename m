From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 18:05:46 +0000
Message-ID: <328280.c2239829081@nixpkgs.nixlore.dev>
In-Reply-To: <328280@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#issuecomment-2239829081
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed with feedback from @tie .

I've hardcoded `gcc` as the linker, because I don't know how to refer to the default runtime host compiler. That is, if I use `pkgsHostTarget.stdenv.cc.cc` instead of `pkgsHostTarget.gcc`, I get a compiler that runs on the build host rather than the runtime host, which is the opposite of what is needed...
