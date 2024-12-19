From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (#1)
Date: Thu, 19 Dec 2024 19:03:28 +0000
Message-ID: <365440.c2555573444@nixpkgs.nixlore.dev>
In-Reply-To: <365440@nixpkgs.nixlore.dev>
References: <365440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365440#issuecomment-2555573444
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley posted a comment directly on the [merged commit](https://github.com/NixOS/nixpkgs/commit/ebd18cf115cc212d9780092e9207e19b800f67a0#r150540436). For visibility, I reproduce it here:

> Hi, I'm not sure why this didn't show up in the automated testing, but this change cannot work because there is no gcc variable to be replaced in setup.sh. It seems that replaceVars is more strict than substituteAll in this regard.

This relates to `pkgs/misc/my-env/default.nix`.

Looking at the nixpkgs-review list, this package was indeed not built. Fix in #366611.
