From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lspce-module: 1.1.0-unstable-2024-07-14 -> 1.1.0-unstable-2024-08-04
Date: Sun, 11 Aug 2024 15:24:27 +0000
Message-ID: <332629.c2282795812@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629#issuecomment-2282795812
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In practical terms, it does not. The only package that really needs lspce-module is lspce-elisp itself.

On the other hand:
- it is a good thing to override `lspce-module`
  - because it should not be a mere implementation detail - a postulate of this PR
- for all intents and purposes, `lspce-module` is a package
- overridable packages (if not all packages) are usually reachable from top-level
  - whether if directly (`lspce`) or indirectly (`emacs.pkgs.lspce`)
  - by far this the easiest way of overriding them, [at least for now](https://github.com/NixOS/nixpkgs/pull/296769)

"Not being useful outside lspce-elisp" does not look like a sufficient motivation to avoid the detachment.

(Unfortunately I can't think about packages with the sole purpose of leveraging other single package; however I don' t believe they don't exist. Bootstrap seeds are a perfect example of this.)
