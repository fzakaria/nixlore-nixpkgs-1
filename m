From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Fri, 16 Feb 2024 16:01:56 +0000
Message-ID: <267548.c1948735604@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1948735604
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, if you're using `home-manager`, extra packages should be added like this to avoid double wrapping:

```nix
programs.emacs = {
  enable = true;
  package = YOUR-EMACS-PACKAGE; # e.g. pkgs.emacs29
  extraPackages = (epkgs: [ epkgs.PACKAGE1 epkgs.PACKAGE2 ]);
};
```
