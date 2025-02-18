From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: optional FIPS module support for openssl 3.x
Date: Tue, 18 Feb 2025 13:37:10 +0000
Message-ID: <324013.c2665743306@nixpkgs.nixlore.dev>
In-Reply-To: <324013@nixpkgs.nixlore.dev>
References: <324013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324013#issuecomment-2665743306
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work you put into this.

I was able to create a new package using this approach (basically `openssl-fips = (import ./fips-override.nix) { openssl = prev.openssl; };`, however is there a way to make this the default for the system's openssl? I'm well aware of the huge rebuild this would cause, but is it even possible due to the way nix is set up? And is my approach even correct? I do see less ciphers in the output of the binaries, so at least that seems to be working.

Trying to override openssl itself gives me infinite recursion errors, and I'm also not sure how to make it work with your example.
