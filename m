From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Wed, 07 Feb 2024 23:32:40 +0000
Message-ID: <286360.c1933114024@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1933114024
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is an important detail:

By default, `insync start` spawns a detached demon. And a workaround I have have tried, without the mentioned fix in this PR, is to run `insync start --no-daemon`. By doing no-daemon, the problem went away.

I have just tried with replacing the last command with 'exec bash "$@"' in the run script and examined its /etc/mtab file:

```
$ trace-symlink /etc/mtab
/etc/mtab
/nix/store/xwkkxf0lg7wvfr4njcc6pvr3iv30abyq-insync-usr-target/etc/mtab
/nix/store/shwapdz34frds1hyp75sjgpwpq4g99s0-insync-chrootenv-etc/etc/mtab
/proc/mounts
/proc/self/mounts
```
