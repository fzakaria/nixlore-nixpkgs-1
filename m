From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ejabberd_23.10_=E2=86=92_24.06?=
Date: Mon, 17 Jun 2024 01:29:07 +0000
Message-ID: <292110.c2172005184@nixpkgs.nixlore.dev>
In-Reply-To: <292110@nixpkgs.nixlore.dev>
References: <292110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292110#issuecomment-2172005184
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I figured it out. It's just because we have an override `{ erlang = erlang_24; }` in `all-packages.nix`, some ABI mismatch I guess. By removing it everything seems to work. I'll do some clean up and testing, then open a PR asap

```shellsession
$ ./result/bin/ejabberdctl 
Failed RPC connection to the node ejabberd@localhost: nodedown

Commands to start an ejabberd node:
  start            Start in server mode
  foreground       Start in server mode (attached)
  foreground-quiet Start in server mode (attached), show only critical messages
  live             Start in interactive mode, with Erlang shell
  iexlive          Start in interactive mode, with Elixir shell

Commands to interact with a running ejabberd node:
  debug            Attach an interactive Erlang shell to a running node
  iexdebug         Attach an interactive Elixir shell to a running node
  etop             Attach to a running node and start Erlang Top
  ping             Send ping to the node, returns pong or pang
  started|stopped  Wait for the node to fully start|stop

Optional parameters when starting an ejabberd node:
  --config-dir dir   Config ejabberd:    /nix/store/p4c84sfmr1isnzbxb17f1whwvdpgpjh5-ejabberd-24.02/etc/ejabberd
  --config file      Config ejabberd:    /nix/store/p4c84sfmr1isnzbxb17f1whwvdpgpjh5-ejabberd-24.02/etc/ejabberd/ejabberd.yml
  --ctl-config file  Config ejabberdctl: /nix/store/p4c84sfmr1isnzbxb17f1whwvdpgpjh5-ejabberd-24.02/etc/ejabberd/ejabberdctl.cfg
  --logs dir         Directory for logs: /nix/store/p4c84sfmr1isnzbxb17f1whwvdpgpjh5-ejabberd-24.02/var/log/ejabberd
  --spool dir        Database spool dir: /nix/store/p4c84sfmr1isnzbxb17f1whwvdpgpjh5-ejabberd-24.02/var/lib/ejabberd
  --node nodename    ejabberd node name: ejabberd@localhost
```
