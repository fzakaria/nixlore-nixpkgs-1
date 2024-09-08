From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Sun, 08 Sep 2024 13:24:28 +0000
Message-ID: <338432.c2336685703@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2336685703
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any string reference inside the wrappers that may cause this top happen? This is not normal behavior of buildInputs. You can run `strings` on the binaries.

The only store path strings shows is the binary that is wrapped, i.e. su in the case I am looking at.

The linux-headers are listed in nix-support/propagated-build-inputs though. Not sure if that's the offending reference or just meta information for the nix-store that there is a reference.
