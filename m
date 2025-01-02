From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Thu, 02 Jan 2025 08:36:08 +0000
Message-ID: <366953.c2567428025@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2567428025
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current requires/wantedBy dependencies present a number of problems, especially for WiFi modules that might not be available at boot time (which is when the boot will be delayed by the service timeout of 1m30s.) Removal of wantedBy in particular avoids such blocking from taking place.

Note that you don't need to specify the interface: leaving it empty the service start script will wait for the first to appear and start the service with that one.

> The upheldBy dependency type will ensure that the supplicant is running for as long as the specified device exists

> Furthermore, once the service fails to launch at boot for this reason, the device appearing at a later date (most relevant to USB-pluggable WiFi antennae,) the WPA supplicant wouldn't be launched

Did you check that wpa_supplicant is actually started when plugging in the device? This is a problem for `networking.interfaces` too (configuring an interface that doesn't necessarily exists at boot, #360092) and the only way I've found was to write a udev rule or override the generated device unit.
