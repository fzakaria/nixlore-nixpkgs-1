From: "1randomguy" <1randomguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Sun, 13 Jul 2025 19:44:49 +0000
Message-ID: <423898.c3067265378@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#issuecomment-3067265378
X-GitHub-Login: 1randomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw when using `configFile` it also removes the setting for the changed cache file location (the default makes it crash), so when writing my config I not only had to know the ddclinet config format, but also the peculiarities of nixos (and ended up looking inside the nix source code of this very module to figure that out).

So in my opinion knowing the ddclient config format for the credentials is a much lower hurdle than that, so having a `secretFile` would have simplified the process a lot for me.

Ultimately it's a design question, but if you don't want a generic `secretFile` it ultimately forces you into knowing all possible options that ddclient might take and making config options for them.
