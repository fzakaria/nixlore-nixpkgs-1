From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Tue, 25 Mar 2025 01:29:18 +0000
Message-ID: <388829.c2749805043@nixpkgs.nixlore.dev>
In-Reply-To: <388829@nixpkgs.nixlore.dev>
References: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829#issuecomment-2749805043
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I proposed a fix in #392928.  That PR will take a few weeks to reach nixos-unstable after it is merged.  In the meantime, you can fix problematic elisp packages locally by overriding their `__structuredAttrs` to `false`.

Here is an example fix for `org-pomodoro`.  First we find that the problematic package is `alert` according to Emacs errors.  Then we override `alert`.

For `withPackages`:
```nix
(pkgs.emacs.pkgs.overrideScope (final: prev: { alert = prev.alert.overrideAttrs { __structuredAttrs = false; }; })).withPackages (epkgs: [ epkgs.org-pomodoro ])
```

For `emacsWithPackagesFromUsePackage` from emacs-overlay:
```nix
pkgs.emacsWithPackagesFromUsePackage { override = final: prev: { alert = prev.alert.overrideAttrs { __structuredAttrs = false; }; }; }
```

For `programs.emacs` from home-manager:
```nix
programs.emacs.extraPackages = epkgs: [ epkgs.org-pomodoro ];
programs.emacs.overrides = final: prev: { alert = prev.alert.overrideAttrs { __structuredAttrs = false; }; };
```
