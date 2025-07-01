From: "x-zvf" <x-zvf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Tue, 01 Jul 2025 12:26:00 +0000
Message-ID: <417102.rc2177476928@nixpkgs.nixlore.dev>
In-Reply-To: <417102.rc2177337276@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.rc2177337276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2177476928
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -83,6 +97,16 @@ in
>            ln -s ${localConfFile} ${localConfFilePath}
>          '';
>  
> +      postStart = lib.optionalString cfg.generateSystemdNetworkdConfig ''
> +        # zerotier-systemd-manager requires http://localhost:9993 to be available,
> +        # which may take some short time.
> +
> +        sleep 5

There is also a time between the port being open, and the HTTP request succeeding (at least I seem to have encountered it at least once). I wrote a bash script to make the http request and ran it in `bash -c` with timeout, however it was too complicated/magic-like to publish.
