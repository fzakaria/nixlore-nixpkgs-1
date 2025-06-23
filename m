From: "x-zvf" <x-zvf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Mon, 23 Jun 2025 13:09:02 +0000
Message-ID: <417102.rc2161599358@nixpkgs.nixlore.dev>
In-Reply-To: <417102.rc2160274412@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.rc2160274412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2161599358
X-GitHub-Login: x-zvf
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

@Prince213 I believe we should rather simply wait for now, with the possibility of improving this at a later date, but I don't really see how.  Do you agree?
