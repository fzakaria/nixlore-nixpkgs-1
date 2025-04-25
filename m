From: "cipherboy" <cipherboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 25 Apr 2025 15:08:14 +0000
Message-ID: <394995.c2830695392@nixpkgs.nixlore.dev>
In-Reply-To: <394995@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#issuecomment-2830695392
X-GitHub-Login: cipherboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @cipherboy, does anything stand against distributing an hsm-enabled build by default on x86_64-linux?

I don't know that I've had issues with architectures, +/- anything I'm missing in miekg/pkcs11. We just already have a lot of architectures and builds upstream, it may not make sense to add too many more unless someone asks. :-) 

My understanding is that this required glibc to work in most instances. In the past, I was unable to even build for musl, though this might've changed in later Go versions. Regardless, most HSM manufacturers build for glibc as well (though I suppose nix might have a SoftHSM build for musl), so the compat library would likely be a dependency for non-glibc. But that's libc, not an architecture discussion.
