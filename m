From: "x-zvf" <x-zvf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Tue, 01 Jul 2025 12:23:42 +0000
Message-ID: <417102.rc2177472762@nixpkgs.nixlore.dev>
In-Reply-To: <417102.rc2177328332@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.rc2177328332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2177472762
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -83,6 +97,16 @@ in
> [...]
> +      postStart = lib.optionalString cfg.generateSystemdNetworkdConfig ''
> +        # zerotier-systemd-manager requires http://localhost:9993 to be available,
> +        # which may take some short time.
> +
> +        sleep 5
> +
> +        # a failure of zerotier-systemd-manager should not take down the zerotierone service.
> +        ${lib.getExe cfg.systemdManagerPackage} || true

Usage of zerotier-systemd-manager is tightly coupled to zerotier-one, as it should be rerun every time zerotier-one is (re-)started, to check for changes in the zerotier network configuration.

While this could be realized with `PartOf=`  and `oneshot`, instead of `WantedBy`, I don't think this really merits another service, especially since that would not eliminate the need for the delay.

Adding another `service.` entry would make this feature less discoverable, and would require one depend on the other, which I am not sure how to do.
