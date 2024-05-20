From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 15:51:50 +0000
Message-ID: <294504.c2120730265@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120730265
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I'm not sure if I understand what you mean with

> I think this is actually worse than having a libpq package, which only pretends to be lib-only, but is in fact a full postgrest_latest package. The use-case should still be clear from the libpq name alone.

But regarding the reference check issue: what about exposing the postgresql the libpq is "derived" from via passthru? Then you could do something like `disallowedReferences = [ buildPackages.libpq buildPackages.libpq.postgresql]`.
