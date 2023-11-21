From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Tue, 21 Nov 2023 17:01:31 +0000
Message-ID: <268995.c1821314187@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#issuecomment-1821314187
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting more from the manpage:

> The machine ID is usually generated from a random source during system installation or first boot and stays constant for all subsequent boots. Optionally, for stateless systems, it is generated during runtime during early boot if necessary.

We should make sure systemd is able to write to this during installation / first boot, but putting it into NixOS configuration sounds wrong.

For the special usecases where it's desired to set this via kernel cmdline, we already have the cmdline config option, but I wouldn't encourage further to set this.
