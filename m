From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Mon, 13 Jan 2025 22:20:11 +0000
Message-ID: <358586.c2588342778@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#issuecomment-2588342778
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to override the caddy source when using `withPlugin`? It seems `(caddy.overrideAttrs (old: { patches = [ .. ]; })).withPlugin { .. }` will not applying the patch at all. Overriding `src` or `version` to use a different version also has no effect.

I tried `(caddy.withPlugin { .. }).overrideAttrs (old: { patches = [ .. ]; })`. It does try to apply the patch, but fails because the source layout is significantly different than upstream.
