From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Mon, 18 Dec 2023 09:34:21 +0000
Message-ID: <273740.c1859932466@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1859932466
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bryango sorry for the long waiting. Well done on https://github.com/tectonic-typesetting/tectonic/pull/1131 ! I really like the general idea, though I left a comment there as you probably noticed..

I think the best way to ensure reproducibility in Nixpkgs most cleanly would be to implement the following design:

- `tectonic-unwrapped` is a derivation that includes some version of your upstream patch https://github.com/tectonic-typesetting/tectonic/pull/1131 .
- `tectonic` is nothing but a wrapping derivation for `tectonic-unwrapped` that includes both:
- - `${biber-for-tectonic}/bin` in it's `$PATH`
- - The `$TECTONIC_WEB_BUNDLE` environment variable ensures the above `biber` is compatible with the bundle.
- `tectonic.passthru.unwrapped` could be another way to access `tectonic-unwrapped`.
- `tectonic.passthru.biber` could be another way to access `biber-for-tectonic`.

This way, users could use the attribute `tectonic-unwrapped` to play around with different bundles if they wish so, and be able to also play with the feature of your patch.
