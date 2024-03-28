From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.libiconv: switch to libiconvReal and add to darwin-aliases
Date: Thu, 28 Mar 2024 18:25:07 +0000
Message-ID: <299613.r1966957671@nixpkgs.nixlore.dev>
In-Reply-To: <299613@nixpkgs.nixlore.dev>
References: <299613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299613#pullrequestreview-1966957671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this is the first use of the darwin compatibility abi in libiconv. I think that the substituteInPlace should be changed to `replace-fail` . looking over the headers it seems that defining `LIBICONV_PLUG` almost has the same effect except that the extensions are not defined. 
https://github.com/NixOS/nixpkgs/blob/bc061915ac2cf395e4d1f021cb565f495edfa24a/pkgs/development/libraries/libiconv/default.nix#L38-L45

looks good otherwise.
