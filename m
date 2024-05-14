From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Tue, 14 May 2024 11:13:21 +0000
Message-ID: <308073.c2109932424@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#issuecomment-2109932424
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a stupid trend in recent software to fail to start without a config. I tried to start it with:
```
$ results/luajitPackages.sofa/bin/sofa
 /nix/store/g1p9296iz8hl66z60spqq23464jnhx6j-luajit-2.1.1693350652/bin/luajit: /home/teto/.config/sofa/config.yaml: No such file or directory
 ```
after creating an empty config:
```
 /nix/store/g1p9296iz8hl66z60spqq23464jnhx6j-luajit-2.1.1693350652/bin/luajit: ...jlf-luajit2.1-sofa-0.4.0-1/share/lua/5.1/sofa/config.lua:36: attempt to index local 'conf' (a nil value)
 ```
 then I picked a random config and got
 ```
$ results/luajitPackages.sofa/bin/sofa
/nix/store/g1p9296iz8hl66z60spqq23464jnhx6j-luajit-2.1.1693350652/bin/luajit: ...ijlf-luajit2.1-sofa-0.4.0-1/share/lua/5.1/sofa/utils.lua:73: bad argument #1 to 'pairs' (table expected, got nil)
```
Do you think it would be possible to add a test ? On the next lua update, I dont feel like manually testing such flimsy software.
