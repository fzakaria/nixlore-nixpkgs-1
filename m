From: "hackerncoder" <hackerncoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS daemon is always started on boot when Avahi is enabled
Date: Fri, 25 Oct 2024 12:34:47 +0000
Message-ID: <348377.c2437663580@nixpkgs.nixlore.dev>
In-Reply-To: <348377@nixpkgs.nixlore.dev>
References: <348377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348377#issuecomment-2437663580
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cups systemd service file comes from upstream (https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/printing/cupsd.nix#L369) where WantedBy is set to `printer.target multi-user.target`. I believe when multi-user.target is reached cups.service is started.

To fix this, https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/printing/cupsd.nix#L378 should be `wantedBy = optionals (cfg.startWhenNeeded) [ "printer.target" ]` (even if this is not the correct way to fix it, this line is useless because of the above)
