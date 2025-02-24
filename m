From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Mon, 24 Feb 2025 20:11:52 +0000
Message-ID: <275304.c2679538089@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2679538089
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman So I *do* need to build iserv?

I guess I'll need to have another look at the logic for the make build system. I've noticed that for the static cross compiler (x86_64-unknown-linux -> x86_64-unknown-linux-musl), GHC used to build iserv and GHCi which it won't anymore. hadrian (at least for 9.8) will still set the internal-interpreter flag for the ghc package, but neglect to build iserv and ghci. Unfortunately, I haven't yet figured out how to get it to build them (even with patching hadrian itself).
