From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: set wantedBy to printer.target if startWhenNeeded
Date: Sun, 01 Dec 2024 14:21:20 +0000
Message-ID: <358452.c2509790670@nixpkgs.nixlore.dev>
In-Reply-To: <358452@nixpkgs.nixlore.dev>
References: <358452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358452#issuecomment-2509790670
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested `nixosTests.printing-socket`, which does `startWhenNeeded = true` and the cups service seems to behave as expected. The test uses `hardware.printers.ensurePrinters` to setup printers on boot, so cupsd is started and the printers are configured, but it's stopped soon afterwards. Also, if I remove `ensurePrinters` cups is never started.

How can I reproduce your issue?
