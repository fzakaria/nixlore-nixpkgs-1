From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/windowManager.exwm: cannot download exwm package
Date: Mon, 23 Jun 2025 19:46:11 +0000
Message-ID: <417854.c2997747769@nixpkgs.nixlore.dev>
In-Reply-To: <417854@nixpkgs.nixlore.dev>
References: <417854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417854#issuecomment-2997747769
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue.

Since f613377b44e8d9e725b801d53b511ed55ce65ad5, elisp packages, including their sources, are no longer cached in cache.nixos.org.  As a result, issues like this appear when their sources are deleted and you do not have them cached locally.

One workaround is to revert f613377b44e8d9e725b801d53b511ed55ce65ad5.  I tried to do so in #389280 taking `emacsPackages` being a deperated alias into consideration.  That PR stalls because of my limited free time.

A proper fix is to rewrite code generation ([emacs2nix](https://github.com/nix-community/emacs2nix)) and `elpaBuild` to use source code instead of upstream built tarballs for (Non-)GNU(-devl) ELPA packages.

---

Before fixes are added to Nixpkgs, affected users can work around issues like this locally by changing the source to an available one:

```nix
exwm.overrideAttrs {
  version = "0.33.0.20250619.190703";
  src = pkgs.fetchurl {
    url = "https://elpa.gnu.org/devel/exwm-0.33.0.20250619.190703.tar";
    hash = "";
  };
}
```

Switching from the stable release (nixos-25.05) to the unstable one (nixos-unstable) will also result in fewer issues like this.

Alternatively, using [emacs-overlay](https://github.com/nix-community/emacs-overlay) will reduce the number of issues like this to 0.

---

cc other Emacs people @adisbladis @AndersonTorres @panchoh
