From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: epson-201401w
Date: Fri, 25 Apr 2025 21:10:23 +0000
Message-ID: <401193.c2831437192@nixpkgs.nixlore.dev>
In-Reply-To: <401193@nixpkgs.nixlore.dev>
References: <401193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401193#issuecomment-2831437192
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Omitting fixbuild.patch from the package description makes the package build successfully.

Introducing 
```nix
      epson-201401w = super.epson-201401w.overrideAttrs {
          patches = [];
      };
```
to my configuration.nix as a nixpkgs override makes the package functional with no immediate regression
