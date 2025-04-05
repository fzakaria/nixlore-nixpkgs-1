From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When syncthing data dir is set to home dir and `key` or `cert` are set then `.config` is owned by root
Date: Sat, 05 Apr 2025 02:36:36 +0000
Message-ID: <324255.c2780151715@nixpkgs.nixlore.dev>
In-Reply-To: <324255@nixpkgs.nixlore.dev>
References: <324255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324255#issuecomment-2780151715
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `install -d` only sets the owner and group on the last component of the path.

This is a little tricky to fix because `configDir` can be set to an arbitrary value.

If you need Syncthing to run a system service, do you really care if its config files are in your home directory? Otherwise you could just let `dataDir` default to `/var/lib/syncthing`, and workaround the issue.

Another option is to run Syncthing as an user service, it is [well supported] in home-manager now.

[well supported]: https://home-manager-options.extranix.com/?query=syncthing&release=master
