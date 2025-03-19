From: "tftio" <tftio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Wed, 19 Mar 2025 14:45:02 +0000
Message-ID: <389617.c2736910194@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2736910194
X-GitHub-Login: tftio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpectedly, the configuration doesn't respect the `vol db path` setting in the afpd.conf:

```sh
% cat /nix/store/d6gvz6dvmncwa8ch2rqsm1xgrb9vx9r7-afp.conf # or wherever

[Global]
afp port=548
extmap file=/nix/store/zd36pgyc557kw793b4g1prp4hscl7b13-extmap.conf
mimic model=TimeCapsule6,106
server name=Hemulen
signature=9531702322137189
vol db path=/etc/netatalk/afp_voluuid.conf

[Homes]
basedir regex=/home
path=netatalk
```
