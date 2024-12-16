From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Mon, 16 Dec 2024 07:31:34 +0000
Message-ID: <363533.c2544802488@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-2544802488
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd-vconsole-setup is not specific to (a)getty, so at least that part of `systemd.additionalUpstreamSystemUnits` needs to be under `console.nix`. I don't know about the other units, to be sure you should test if your patch doesn't break kmscon.

It is already:
https://github.com/msanft/nixpkgs/blob/ec6c4f610fc59a8dbdf8f4bb5a2bc1c8979f6475/nixos/modules/config/console.nix#L157-L159

I'll remove the duplicated entry in `getty.nix` though.
