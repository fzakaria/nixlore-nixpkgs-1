From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honk: 1.3.1 -> 1.4.1
Date: Mon, 12 Aug 2024 10:39:51 +0000
Message-ID: <334082.c2283628309@nixpkgs.nixlore.dev>
In-Reply-To: <334082@nixpkgs.nixlore.dev>
References: <334082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334082#issuecomment-2283628309
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service setup is failing for two reasons:

Before 1.4.0, the fields to set for initiating a database were in this order:

`username, password, host:port, servername` (https://github.com/NixOS/nixpkgs/blob/2e11a22606820ece544b1b7f14de9ae32392ef9a/nixos/modules/services/web-apps/honk.nix#L17)

Starting from 1.4.0, this has changed, and it is now: `host:port, servername, username, password`.

On top of that, and this is the real reason why tests are broken, is that we can't really read them from `STDIN` any longer.

So, doing `echo -e "localhost\nlocalhost\nuser\npassword" | ./result/bin/honk -datadir ./db init` does not work.
