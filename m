From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 15:25:35 +0000
Message-ID: <273740.c1854139656@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1854139656
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe the `--web-bundle` option could allow us to stick to a specific bundle version which includes a biblatex version that supports our `biber` version we force here. Using this option needs testing though, and perhaps even documentation in the `meta.longDescription`.

> In fact, if the `--web-bundle` option proves to work, perhaps we can even feel confident enough to force this wrapping for main tectonic as well, and not introduce a new `tectonic-with-biber` attribute.

> There's also the middle-way betweeen your approach and the above, which would be to provide an unwrapped `tectonic.unwrapped` and keep the main `tectonic` derivation the wrapped one.

This is interesting, but I need some time to take a look and see how to implement that!

> I agree that touching `all-packages.nix` is a headache :) Still you can create that derivation in a separate file, (use `pkgs/by-name/bi/biber-for-tectonic` to further ease yourself).

This is cool! I didn't know this! But after some thought, I think this scheme places the biber override far away from `tectonic` and `biber`, which is somewhat cumbersome.

In the end, I decided to collapse `biberVersions` and move the `biber-for-tectonic` definition to `tectonic/biber.nix`. Please see whether it is okay this way!
