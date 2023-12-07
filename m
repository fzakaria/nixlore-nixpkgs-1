From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Update site.tmac to conceal glyph usage errors
Date: Thu, 07 Dec 2023 14:35:29 +0000
Message-ID: <272490.c1845453374@nixpkgs.nixlore.dev>
In-Reply-To: <272490@nixpkgs.nixlore.dev>
References: <272490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272490#issuecomment-1845453374
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been living with the patched `site.tmac` in home-manager (on top of `master`) and it looks good to me. Though I don't know how to get people to look at and review this PR...
home-manager setup
```nix
  programs.man = {
    enable = true;
    package = pkgs.man.override {
      groff = pkgs.groff.overrideAttrs (prevAttrs: let
        site-tmac = pkgs.fetchurl {
          url = "https://raw.githubusercontent.com/afh/nixpkgs/groff-man-compat-staging/pkgs/tools/text/groff/site.tmac";
          hash = "sha256-IOiTr1KF1Y4QiLTGdzaJXdpGxSzlj5dXqoTVhHJXBQQ=";
        };
      in {
        postInstall = prevAttrs.postInstall + ''
          for f in 'man.local' 'mdoc.local'; do
            cat '${site-tmac}' > "$out/share/groff/site-tmac/$f"
          done
        '';
      });
    };
  };
```
