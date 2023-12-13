From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 12:14:48 +0000
Message-ID: <273740.c1853808332@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1853808332
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have simply the structure of `biberVersions` in `biber/version.nix`. Now there is no change of `biber/default.nix`.

However, we need to do `biber.override { version = ...; }` first and then `.overrideAttrs`, otherwise the `meta.name` attribute would be wrong. It seems that this is due to the wrapping of mkDerivation by `buildPerlModule`.
