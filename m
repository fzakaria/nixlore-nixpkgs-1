From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/aide: init module
Date: Wed, 22 May 2024 06:00:21 +0000
Message-ID: <269375.c2123926013@nixpkgs.nixlore.dev>
In-Reply-To: <269375@nixpkgs.nixlore.dev>
References: <269375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269375#issuecomment-2123926013
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested your module and after the configuration has been adjusted, I get the following error in the aide-init service / when I run `aide --config ... --init`:
> ERROR: (default): open (read/write) failed for file ‘/nix/store/l46r5hljvsplwmpp75kb2ym60zl1gi88-aide-0.18.6/etc/aide.db.new’: No such file or directory

I think, due to omiting the `--disable-default-db` flag in [pkgs/tools/security/aide/default.nix](https://github.com/NixOS/nixpkgs/blob/23.11/pkgs/tools/security/aide/default.nix#L16-L20), [this code (aide/configure.ac)](https://github.com/aide/aide/blob/v0.18.x/configure.ac#L421-L442) sets this `DEFAULT_DB_OUT` variable, which is being used by the `--init` command.

There are also [options for `database_out`](https://github.com/aide/aide/blob/93831c717eaaa19d58da12ebeb28607cc6d43116/doc/aide.conf.5#L78-L81) but I'm not sure how they relate to the init command.
