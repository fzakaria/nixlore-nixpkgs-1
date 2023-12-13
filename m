From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 13:14:59 +0000
Message-ID: <273740.c1853898279@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1853898279
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I later settled on the `biberVersions` abstraction because by doing this, when it comes to updating biber, everything can be done by updating `biber/versions.nix`, without touching any other file. We don't need to touch `all-packages.nix` or `biber` at all.

I agree that touching `all-packages.nix` is a headache :) Still you can create that derivation in a separate file, (use `pkgs/by-name/bi/biber-for-tectonic` to further ease yourself).

> > I was thinking, perhaps we can force Tectonic to use a web bundle that we know for sure is compatible with a certain Biber package? Then at least we know we will overcome the downside presented above.
> 
> That's brilliant, but I am not sure whether there is an API for that in tectonic...

See the main comment of the last review about the `--web-bundle` Tectonic option.

> Yes, I agree and I share all your concerns. The reason I chose to do this now is that the [tectonic development is slowing down](https://github.com/tectonic-typesetting/tectonic/discussions/1122). This is bad news for tectonic but good news for downstream, since it would not be too difficult to keep up. Also since I am a keen user of both biber and tectonic, I have committed myself to be the maintainer (of the wrappers).

Thanks for the link! I think it should be mentioned in the comments at the `biber-for-tectonic/package.nix` file that this thread strengthens our motivation to maintain `tectonic` as we do and that `biber-for-tectonic` package this way. In fact, if the `--web-bundle` option proves to work, perhaps we can even feel confident enough to force this wrapping for main tectonic as well, and not introduce a new `tectonic-with-biber` attribute.

There's also the middle-way betweeen your approach and the above, which would be to provide an unwrapped `tectonic.unwrapped` and keep the main `tectonic` derivation the wrapped one.
