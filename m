From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: init at 1.6.1
Date: Fri, 01 Mar 2024 02:03:29 +0000
Message-ID: <292014.r1910193570@nixpkgs.nixlore.dev>
In-Reply-To: <292014@nixpkgs.nixlore.dev>
References: <292014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292014#pullrequestreview-1910193570
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.
FYI, there's a little trick to avoid this `let` binding dance.
You can refer to `opengist` in the set of inputs of that package, i.e. `{ lib, buildGoModule, opengist, ... }:`

Then, you can set `version/src` normally without any let-binding and construct the frontend in-place inside the expr, then you refer to `inherit (opengist) version src;` to inherit from opengist itself.

This enables nice override properties without `finalAttrs` support (if I'm not wrong…).

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
