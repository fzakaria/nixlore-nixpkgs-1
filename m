From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: supermodel
Date: Fri, 18 Apr 2025 20:49:36 +0000
Message-ID: <399792.c2816173674@nixpkgs.nixlore.dev>
In-Reply-To: <399792@nixpkgs.nixlore.dev>
References: <399792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399792#issuecomment-2816173674
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for now. `libX11` needs to be added to the buildInputs:
``` nix
(supermodel.overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ xorg.libX11 ];
}))
```
