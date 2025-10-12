From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sun, 12 Oct 2025 13:30:05 +0000
Message-ID: <341129.rc2424045209@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2424045209
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,107 @@
> [...]
> +          "drm_xen_front"
> +          "snd_xen_front"
> +        ];
> +      };
> +
> +      services = {
> +        # Send syslog messages to the Xen console.
> +        syslogd.tty = "hvc0";

I recommend removing this.

1. For DomUs, `syslogd.tty = "hvc0"` was [implemented by Eelco since 2010](https://github.com/NixOS/nixpkgs/commit/8b5fba494220b31726a90409db18dbd123224cb5), but now journald is the modern infrastructure to centralize logs, and `syslogd` is disabled by default. Setting `syslogd.tty` to `hvc0` would do nothing.
2. I believe that `hvc0` should be as silent as possible, at least for PV/PVH. Because if the system is broken, then the SA needs to access it via `xl console` on Dom0, and until that point, additional outputs other than those from user interaction might disturb the user during the rescue process.

I also want to advocate setting `boot.kernelParams = [ "console=hvc0" ];` for DomUs instead of using it as log output. Not only would that offer a better UX (prints the booting process so PV/PVH users would have something to look at before the welcome message and the login prompt), but that would also encourage the kernel to print panic messages, once the kernel panic happens.
