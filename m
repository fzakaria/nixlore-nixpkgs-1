From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 06:39:10 +0000
Message-ID: <419604.c3022077979@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3022077979
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I lost what you had done with -tui with all the rebases haha, would you mind pushing that to another branch?
> 
> I think either we should have a way of exposing both to $out, or build first the -tui and use it as an input for opencode.
> 
> Maybe as a dependency in run-time? see buildInputs vs nativeBuildInputs

I agree. I could do better 😄

@alejandro-angulo thanks for linking that issue. According to https://github.com/sst/opencode/issues/462#issuecomment-3014503697 elf stripping needs to be disabled else the javascript code is removed from the bundle and we just get bun. So I added `dontStrip = true` to the old package derivation with `bun build`. This seems to work for me on `aarch64-linux`. Can someone confirm that?
