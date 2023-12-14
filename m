From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 21:07:13 +0000
Message-ID: <274220.rc1427285249@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1427285249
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

There's something still fishy with this, I need to debug a bit more why MODE isn't sufficient to set the permissions.
