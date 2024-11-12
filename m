From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: all rPackages which `requireX` on Darwin platforms (MacOS)
Date: Tue, 12 Nov 2024 11:38:58 +0000
Message-ID: <319189.c2470305906@nixpkgs.nixlore.dev>
In-Reply-To: <319189@nixpkgs.nixlore.dev>
References: <319189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319189#issuecomment-2470305906
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve recently got a mac specifically for things like this, so I will take a stab at it. Probably in `generic-builder.nix` something like:

```
stdenv.mkDerivation ({
  buildInputs = buildInputs ++ [R gettext] ++
                lib.optionals requireX [util-linux xvfb-run] ++
                lib.optionals stdenv.isDarwin [Cocoa Foundation gfortran libiconv] ++
                lib.optionals (requireX && stdenv.isDarwin) [xquartz];
```

as you did for #316086 should work.
