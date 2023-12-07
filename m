From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Update site.tmac to conceal glyph usage errors
Date: Thu, 07 Dec 2023 01:44:20 +0000
Message-ID: <272490.c1844012271@nixpkgs.nixlore.dev>
In-Reply-To: <272490@nixpkgs.nixlore.dev>
References: <272490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272490#issuecomment-1844012271
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm `man-db` builds fine in `staging` on `x86_64-linux` and is free of issues:
```console
$ nix build github:afh/nixpkgs/groff-man-compat-staging#man --print-out-paths 
/nix/store/kk6j4990lyqb52mq1qpxa31yzk8gggkj-man-db-2.12.0

$ nix-shell -p nix-info --run "nix-info -m" | sed -E "s|$HOME|\$HOME|g"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```
