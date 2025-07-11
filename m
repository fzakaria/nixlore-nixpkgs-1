From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 11 Jul 2025 11:34:13 +0000
Message-ID: <392292.rc2200489668@nixpkgs.nixlore.dev>
In-Reply-To: <392292.rc2191773872@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.rc2191773872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2200489668
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -471,7 +471,7 @@ In addition to numerous new and upgraded packages, this release includes the fol
>  
>  - [EVCC](https://evcc.io) is an EV charge controller with PV integration. It supports a multitude of chargers, meters, vehicle APIs and more and ties that together with a well-tested backend and a lightweight web frontend. Available as [services.evcc](#opt-services.evcc.enable).
>  
> -- [expressvpn](https://www.expressvpn.com), the CLI client for ExpressVPN. Available as [services.expressvpn](#opt-services.expressvpn.enable).
> +- [expressvpn](https://www.expressvpn.com), the CLI client for ExpressVPN. Available as [services.expressvpn]. (Renamed to [services.expressvpn-service](#opt-services.expressvpn-service.enable) in ExpressVPN version 4 gui client).

> Would like to ask why the rename to `services.expressvpn-service`? This in itself didn't add more meaning to the option name and but made it more verbose. This includes many places in the PR.

I have 3 motivations to do this.
1. I just mimic the official install script. Please look at the bottom of this reply.
2. v4 service is NOT compatible with v3. This might be a reason why the original developers have changed its name.
3. I sometimes get hints to solve my problem by searching the internet for service name and reading discussion about non-NixOS Linux distribution. Using the same name as other distributions might help other NixOS users in the same manner.

However, I am open to revert to the previous name.

#!/bin/bash
...
readonly serviceName="expressvpn-service"
readonly systemdServiceLocation="/etc/systemd/system/${serviceName}.service"
readonly sysvinitServiceLocation="/etc/init.d/${serviceName}"
readonly openrcServiceLocation="/etc/init.d/${serviceName}"
