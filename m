From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to lets encrypt production URL instead of null, mention lets encrypt staging URI
Date: Tue, 06 Feb 2024 21:45:22 +0000
Message-ID: <270221.c1930803009@nixpkgs.nixlore.dev>
In-Reply-To: <270221@nixpkgs.nixlore.dev>
References: <270221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270221#issuecomment-1930803009
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin If by `CAA` records you mean specifically `CAA` records with `accounturi`, then yes, those are broken now.

Very good catch!

Also only just noticing now, because it changes the `accountHash`, we essentially mass-renew any certificates on `nixos-rebuild switch` once while migrating to the new account directories.

Anyone against reverting this for now and maybe giving it another go in the future?
