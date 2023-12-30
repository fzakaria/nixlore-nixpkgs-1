From: "gebi" <gebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade replaces sqlite 3.43.2 with sqlite-20190813-git with missing sqlite3 binary
Date: Sat, 30 Dec 2023 14:46:18 +0000
Message-ID: <277571.c1872541161@nixpkgs.nixlore.dev>
In-Reply-To: <277571@nixpkgs.nixlore.dev>
References: <277571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277571#issuecomment-1872541161
X-GitHub-Login: gebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok that's strange...

if i take a look at the pkg contents everything points to `sqlite-3.43.2`, but i still get upgraded to `sqlite-20190813-git` everywhere.

i tried showing the content of the pkg with
```shell
# find $(nix-build '<nixpkgs>' -A sqlite --no-link)
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin/bin
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin/bin/sqlite3
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin/share
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin/share/man
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin/share/man/man1
/nix/store/c1r78xcyvkkvsax259d9v4k787bfvv7j-sqlite-3.43.2-bin/share/man/man1/sqlite3.1.gz
```
but still `nix-env` insists on `sqlite-20190813-git` and keeping it
```
# nix-env -qc
nix-2.19.2           = 2.19.2
nss-cacert-3.92      < 3.95
sqlite-20190813-git  = 20190813-git
```
