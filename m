From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdrplay: disable telemetry
Date: Sun, 15 Dec 2024 14:30:04 +0000
Message-ID: <346704.c2543895445@nixpkgs.nixlore.dev>
In-Reply-To: <346704@nixpkgs.nixlore.dev>
References: <346704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346704#issuecomment-2543895445
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested running the API service in an isolated network namespace by setting `systemd.services.sdrplayApi.serviceConfig.PrivateNetwork` to `true`, but this blocks the client library (libsdrplay_api.so) from communicating with the service and thus does not show the SDR dongle in the list of available devices (tested with: GQRX, SDR++, SDRAngel).

I did also verify that `api.sdrplay.com` is **not** used on the company homepage, but I cannot do the same for their official web shop because they block access from EU IPs.

Of course, a solution other than blocking the domain system-wide would be preferred. This issue also raises the question whether setting `NIXPKGS_ALLOW_UNFREE=1` constitutes consent to various privacy policies and telemetry collection agreements (in the absence of a GUI that asks for consent).
