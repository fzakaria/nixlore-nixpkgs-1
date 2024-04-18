From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Thu, 18 Apr 2024 16:59:54 +0000
Message-ID: <301821.c2064565641@nixpkgs.nixlore.dev>
In-Reply-To: <301821@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#issuecomment-2064565641
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I did some testing, and it looks like `singe` based games don't really respect the `homedir` property, which means that they try to load from the `pwd`, which is inside the nix store.

I could do a few things about this:
1: delegate the installation of game files to the user
2: patch all usages of `pics` `sound` and `fonts` to point to the nix store regardless of the `datadir` setting.

I'll do the first one for now.

Now you'll just be able to run `singe <gamename>` or `hypseus <gamename>` without manual calls to `hypseus.bin`
