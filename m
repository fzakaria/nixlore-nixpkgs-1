From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Sun, 22 Jun 2025 09:13:38 +0000
Message-ID: <417102.rc2160274412@nixpkgs.nixlore.dev>
In-Reply-To: <417102.patch.e64f6b49ffa3@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.patch.e64f6b49ffa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2160274412
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -83,6 +96,14 @@ in
>            ln -s ${localConfFile} ${localConfFilePath}
>          '';
>  
> +      postStart =
> +        lib.optionalString (cfg.generateSystemdNetworkdConfig && cfg.systemdManagerPackage != null)
> +          ''
> +            # let zerotier connect before attempting to configure dns
> +            sleep 5

Any other way besides waiting?
