From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Mon, 18 Dec 2023 11:17:13 +0000
Message-ID: <274220.rc1429951828@nixpkgs.nixlore.dev>
In-Reply-To: <274220.rc1427285249@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev> <274220.rc1427285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1429951828
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waagent/udev-set-mode-with-MODE.patch b/pkgs/applications/networking/cluster/waagent/udev-set-mode-with-MODE.patch
> @@ -0,0 +1,27 @@
> [...]
> +-ATTR{sys_vendor}!="Microsoft Corporation", GOTO="product_uuid-exit"
> +-ATTR{product_name}!="Virtual Machine", GOTO="product_uuid-exit"
> +-TEST!="/sys/devices/virtual/dmi/id/product_uuid", GOTO="product_uuid-exit"
> +-
> +-RUN+="/bin/chmod 0444 /sys/devices/virtual/dmi/id/product_uuid"
> +-
> +-LABEL="product_uuid-exit"
> ++SUBSYSTEM=="dmi", ATTR{sys_vendor}=="Microsoft Corporation", ATTR{product_name}=="Virtual Machine", MODE="0444"

`/sys/devices/virtual/dmi/id/product_uuid` is not a device by itself, so setting `MODE` doesn't work. I'll replace this with an abslute path to coreutils.
