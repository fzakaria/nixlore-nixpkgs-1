From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Tue, 06 May 2025 03:35:42 +0000
Message-ID: <403252.c2853180694@nixpkgs.nixlore.dev>
In-Reply-To: <403252@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#issuecomment-2853180694
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build step (done by `deno task build:fast`) does a lot, downloading a bunch of JS, CSS,  and fonts as well as building 3 separate JS bundles (server, client, webkit). This package is not going to work with until we have proper support for handling Deno builds (#196124). You would also need to replace all the extra logic in `scripts/build.ts` with the Nix equivalent. I think this package should be marked as broken or removed in the meantime.
