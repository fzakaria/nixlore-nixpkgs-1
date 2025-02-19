From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: optional FIPS module support for openssl 3.x
Date: Wed, 19 Feb 2025 10:34:19 +0000
Message-ID: <324013.c2668225271@nixpkgs.nixlore.dev>
In-Reply-To: <324013@nixpkgs.nixlore.dev>
References: <324013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324013#issuecomment-2668225271
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm already using this as part of an overlay, however I do get infinite recursion errors when trying to use it for openssl itself instead of creating a new package as in my example. So what I wrote above works, but `openssl = (import ./fips-override.nix) { openssl = prev.openssl; };` doesn't. Still thank you, I thought maybe you had a working example.

BTW, the openssl package built this way worked perfectly fine from a quick check, showing both the base and the FIPS provider. For the time being, I'll probably override key packages to use this version of openssl instead of the base one.
