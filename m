From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.wireless: wpa_supplicant.service crash when empty device list are passed
Date: Mon, 08 Sep 2025 09:08:54 +0000
Message-ID: <415837.c3265334420@nixpkgs.nixlore.dev>
In-Reply-To: <415837@nixpkgs.nixlore.dev>
References: <415837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415837#issuecomment-3265334420
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not "crashing": wpa_supplicant is exiting with an error, and the log clearly says why.

Agree, crashing is bad choice of words. Exit with non-null status code.

> I could add an assertion, so that you can't build such an empty configuration, but some people like to simply enable the daemon and write /etc/wpa_supplicant.conf manually.

I'd prefer the assertion. I'd expect that if nixos system configuration completes than after switching to this system there would be no failed systemd units. The only exception is things that is not under nixos control: like presence of network interface in the system. But in this particular case we can predict that his combination of options would lead to the systemd service to be in failed state.
