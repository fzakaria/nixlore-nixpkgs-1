From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: init at 1.6.1
Date: Fri, 01 Mar 2024 21:48:29 +0000
Message-ID: <292014.c1973971938@nixpkgs.nixlore.dev>
In-Reply-To: <292014@nixpkgs.nixlore.dev>
References: <292014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292014#issuecomment-1973971938
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me. FYI, there's a little trick to avoid this `let` binding dance. You can refer to `opengist` in the set of inputs of that package, i.e. `{ lib, buildGoModule, opengist, ... }:`
> 
> Then, you can set `version/src` normally without any let-binding and construct the frontend in-place inside the expr, then you refer to `inherit (opengist) version src;` to inherit from opengist itself.
> 
> This enables nice override properties without `finalAttrs` support (if I'm not wrong…).

Oh, evil :P I think I am going to leave it alone since I like more being able to tolerate the package being renamed, e.g.

https://github.com/NixOS/nixpkgs/issues/273815  🥺🥺🥺🥺
