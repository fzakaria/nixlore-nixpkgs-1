From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Mon, 16 Sep 2024 19:12:10 +0000
Message-ID: <309025.c2353713270@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2353713270
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize the current state of things:
- the default is dependent on `stateVersion`, as intended from the start ;
  in particular, this **cannot break existing installs** without user intervention (bumping `stateVersion`) ... or `stateVersion` not being defined, but that causes a very obvious warning on every eval ;
- removing stateful `authorized_keys` prevents a class of security issues that already occured in NixOS, and is likely to reoccur with anything which trusts SSH keys as an authentication vector.

I propose we move forwards with this, assuming there is no further opposition.  In particular, @pbsds & @winterqt, could you clarify whether/why you feel a warning is necessary when using the `stateVersion` mechanism?
