From: "samualtnorman" <samualtnorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubo: state-related "cannot connect to the api" error
Date: Wed, 07 Feb 2024 16:53:41 +0000
Message-ID: <265048.c1932475208@nixpkgs.nixlore.dev>
In-Reply-To: <265048@nixpkgs.nixlore.dev>
References: <265048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265048#issuecomment-1932475208
X-GitHub-Login: samualtnorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this definitely fixed?
after adding `services.kubo.enable = true;` and running `ipfs cat`, I get
```
Error: cannot connect to the api. Is the daemon running? To run as a standalone CLI command remove the api file in `$IPFS_PATH/api`
```
the contents of the file at `$IPFS_PATH/api` is
```
/unix/run/ipfs.sock
```
but `ls $(cat $IPFS_PATH/api)` gives me
```
ls: cannot access '/unix/run/ipfs.sock': No such file or directory
```
the actual path of this `api` file is `/run/ipfs.sock` not `/unix/run/ipfs.sock`
