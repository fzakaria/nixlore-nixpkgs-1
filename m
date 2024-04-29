From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: 9.1 -> 10.0
Date: Mon, 29 Apr 2024 11:12:00 +0000
Message-ID: <304232.c2082447708@nixpkgs.nixlore.dev>
In-Reply-To: <304232@nixpkgs.nixlore.dev>
References: <304232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304232#issuecomment-2082447708
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @woffs What's your opinion regarding the breaking changes list?
> 
> per-daemon conf has to be replaced by unified config. this has to be reworked in the module, but seems to simplify things.

FRR 10.0 also works fine with per-daemon config files in the NixOS setting. It is just not able to write them back to disk after changes in vtysh/mgmtd (which is nevertheless not possible on NixOS due to read-only config out of the store). I'd not change anything in the module for 10.0. Unifying the config to a single frr.conf will at least break user configs with the same route-map or prefix list names in different per-daemon config.

Let's justs state multiple config files as deprecated and unify them in the future otherwise it IMHO breaks config without necessity.
