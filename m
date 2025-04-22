From: "evilwombat" <evilwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Tue, 22 Apr 2025 10:49:34 +0000
Message-ID: <308028.c2820932941@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2820932941
X-GitHub-Login: evilwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's going on with Nix, but the new xone driver expects both firmware files to be present. The original xone_dongle.bin will be used for all standard dongles and the 045e_02e6.bin version will be used for the 02e6 hardware variant. Since the user could plug in a different dongle at any time, both firmware files need to be present in /lib, available for to the driver to choose. The driver already knows to select between them.

In theory, it seems correct for a "firmware" package to install/distribute both files - having two packages for two versions of the firmware seems a bit too fine-grained. But, I don't know how y'all do it over in the nix world.

The 045e_02e6 firmware file should never be used with "standard" dongles - the driver will not try to load the 02e6.bin file for a non-02e6 variant. The only way this can happen is if someone renames the 02e6.bin file to simply "xone_dongle.bin", which would be incorrect.
