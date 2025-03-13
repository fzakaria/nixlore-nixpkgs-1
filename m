From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Thu, 13 Mar 2025 11:58:42 +0000
Message-ID: <385549.c2721011404@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2721011404
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, how about this then?  It defaults to x86-64 (which we have to set so that the build doesn't detect AVX-512 at configure-time), but people with better computers can select a more recent architecture.

```
    buildArch ? "x86-64",
...
    # See the following for context:
    # https://github.com/NixOS/nixpkgs/pull/385549
    (lib.optionalString stdenv.hostPlatform.isx86_64 "-DBUILD_ARCH=${buildArch}")
```
