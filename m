From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: all outPaths should be evaluate-able
Date: Thu, 14 Dec 2023 20:00:58 +0000
Message-ID: <273794.c1856501261@nixpkgs.nixlore.dev>
In-Reply-To: <273794@nixpkgs.nixlore.dev>
References: <273794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273794#issuecomment-1856501261
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are my takeaways:

> [!Important]
>
> 1. All default attributes should evaluate successfully.
> 2. Incoherent configurations should be caught by assertion.
> 3. Invalid configurations which will fail to build or run should be marked as broken.
> 4. Supported platforms should not be conditional on configuration.

> [!Note]
> Our conditional platform logic exists only because we do not have a platform specific to Jetson and instead re-use `aarch64-linux`.

I'll see if I can work with this. One thing of note from the conversation in Matrix:

Consumers of our packages can use `meta.unsupported`, a derived attribute: https://github.com/NixOS/nixpkgs/blob/fd7914c96f7c006047e0154dd239aa2396478094/pkgs/stdenv/generic/check-meta.nix#L310-L364

This would allow them to avoid checking for existence of a package in our package set, and instead condition on `meta.unsupported`.
