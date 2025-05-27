From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 27 May 2025 17:16:31 +0000
Message-ID: <410912.c2913349979@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2913349979
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doveconf would have to run on the machine that's actually running Dovecot, because the program will fail if e.g. the `dovenull` user doesn't exist

I think the idea is to write the config file in a `runCommand` derivation. Within that buildscript you'd have to set up or stub whatever minimal environment `doveconf -c` needs to run. You should avoid writing config files at runtime (e.g. in activation scripts).

I don't think you can create users in a build sandbox, but maybe there's some env var, flag or config you can use to tell `doveconf` to use the builder's user instead?
