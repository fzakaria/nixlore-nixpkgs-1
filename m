From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Armagetronad Segmentation fault
Date: Fri, 27 Oct 2023 19:00:20 +0000
Message-ID: <263244.c1783374063@nixpkgs.nixlore.dev>
In-Reply-To: <263244@nixpkgs.nixlore.dev>
References: <263244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263244#issuecomment-1783374063
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, `nix run github:numinit/nixpkgs/armagetronad#armagetronad` no longer crashes. I previously tried running it with this overlay:
```nix
armagetronadOverlay = self: super: {
  armagetronad = super.armagetronad.overrideAttrs (oldAttrs: {
    src = pkgs.fetchurl {
      url = "https://launchpad.net/armagetronad/0.2.9/0.2.9.1.1/+download/armagetronad-0.2.9.1.1.tbz";
      hash = "sha256-9hfecA7PHdEfdeKTLudHlnKREjUtXKuqK8R5rdff/TI=";
    };
  });
}
```
However, it would still segfault. So the issue must have been `--enable-memmanager` as mentioned in your PR.
