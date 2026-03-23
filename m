From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 23 Mar 2026 17:48:19 +0000
Message-ID: <332296.c4112566401@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-4112566401
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit couple quirks in my setup but was finally able to provision matter-over-thread devices
- provisioning in home-assistant app didn't work (probably something with ipv6 routing between phone and otbr&hass machine)
- provisioning via matter-server webui needed a tweak to work (see https://github.com/NixOS/nixpkgs/issues/502703)
- setting backbone interface to `lo` didn't work - couldn't `ping -6 <joined device>` from otbr host, `wpan0` worked (note that with webui provisioning I didn't need to expose the devices to LAN in the end)
