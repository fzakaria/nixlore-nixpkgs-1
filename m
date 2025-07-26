From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: aic8800_driver
Date: Sat, 26 Jul 2025 21:34:41 +0000
Message-ID: <342133.c3123408081@nixpkgs.nixlore.dev>
In-Reply-To: <342133@nixpkgs.nixlore.dev>
References: <342133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342133#issuecomment-3123408081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sources / a somewhat more up-to-date copy seems to be living in https://github.com/radxa-pkg/aic8800.

It seems however "aic8800 drivers" are three slightly different (and mutually exclusive!) drivers, each probably a slowly diverging copy of each other. If you want to have a fun time, do a recursive diff between src/{PCIE,SDIO,USB}/driver_fw/driver[s].

While probably a maintenance nightmare for development in radxa-pkg/aic8800,, this is also something hard to package in nixpkgs. We would need to add three different packages, and each user would need to explicitly select the driver package for their hardware.

The proper way forward long-term should really be mainline drivers...
