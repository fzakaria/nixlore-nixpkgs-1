From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Wed, 27 Aug 2025 21:37:51 +0000
Message-ID: <423615.c3229824704@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3229824704
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did you get the `nix-diff` output

I did a `git fetch upstream pull/423615/head:pr-423615/addMetaAttrs` to get a local branch, then did a loop over the changed names with a little bash script that did 

1. `git checkout pr-423615/addMetaAttrs`
2. `DRV_AFTER=$(nix-instantiate -A $name)`
3. `git checkout HEAD^1`
4. `DRV_BEFORE=$(nix-instantiate -A $name)`
5. `nix-diff --line-oriented --color=never $DRV_BEFORE $DRV_AFTER > /tmp/$name.diff`

Then I looked at them.
