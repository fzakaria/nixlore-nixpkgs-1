From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Fri, 28 Mar 2025 13:37:15 +0000
Message-ID: <393509.c2761391249@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2761391249
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since other Nixpkgs maintainers are critical of the vendoring approach, we could just drop the `2_26` path component and make the files work for multiple Nix versions, as we did before. More work, but it'd feel more "Nixpkgs native"
If we go this route, next steps
- `mv vendor/2_26/* modular/`
- Drop the fileset attrs
- Drop the `.version` file and make it a parameter that `default.nix` injects (as usual)
- Add updater for the source json or make it the same as `default.nix` < 2.26
- Drop `localSourceLayer`

Unless I forgot something, that will make it a completely normal Nixpkgs package set.

That gives us no path to make syncing exprs easier, but so be it. Short of things like disabling the AWS dep, the exprs should be quite stable by now.

If we don't do this, alternative solutions:
- Move the filesets to separate files, so that they can be omitted easily from Nixpkgs.
- Make the package layers first class Nixpkgs citizens.
  (It's just the logical conclusion of `finalAttrs` and/or https://github.com/NixOS/nixpkgs/pull/296769 anyway)

I believe this would cover most of the "weirdness" (my phrasing).
