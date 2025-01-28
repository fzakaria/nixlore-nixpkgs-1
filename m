From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: fix indentation of extraConfig
Date: Tue, 28 Jan 2025 12:48:05 +0000
Message-ID: <377482.rc1932106090@nixpkgs.nixlore.dev>
In-Reply-To: <377482.patch.fbf681227517@nixpkgs.nixlore.dev>
References: <377482@nixpkgs.nixlore.dev> <377482.patch.fbf681227517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377482#discussion_r1932106090
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -94,7 +94,7 @@ let
>          ++ optional (pskString != null) "psk=${pskString}"
>          ++ optionals (opts.auth != null) (filter (x: x != "") (splitString "\n" opts.auth))
>          ++ optional (opts.priority != null) "priority=${toString opts.priority}"
> -        ++ optional (opts.extraConfig != "") opts.extraConfig;
> +        ++ optionals (opts.extraConfig != "") (filter (x: x != "") (splitString "\n" opts.extraConfig));

nit: `opts.extraConfig != ""` is not necessary
```suggestion
        ++ filter (x: x != "") (splitString "\n" opts.extraConfig);
```
