From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Wed, 15 Oct 2025 14:21:18 +0000
Message-ID: <421125.rc2432764374@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2432764374
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

Only about a hundred derivations have `srcs` attr set, so I think we should optimise for it to be missing. Also, we don't really need to flatten it twice since we're already concatenating them. Something along these lines:

```suggestion
                  # some of the srcs may not have a PURL
                  if ! attrs ? srcs then
                    [ ]
                  else if isList attrs.srcs then
                    concatMap (drv: drv.meta.identifiers.purls or [ ]) attrs.srcs
                  else
                    attrs.srcs.meta.identifiers.purls or [ ]
```
