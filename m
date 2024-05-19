From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sun, 19 May 2024 05:53:27 +0000
Message-ID: <307074.rc1605953242@nixpkgs.nixlore.dev>
In-Reply-To: <307074.rc1597441383@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.rc1597441383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1605953242
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '' + lib.optionalString (cfg.temp_file != null) ''
> +    TEMP_FILE=${cfg.temp_file}
> +  '' + lib.optionalString (cfg.core != null) ''
> +    CORE=${toString cfg.core}
> +  '' + lib.optionalString (cfg.log_file != null) ''
> +    LOG_FILE=${cfg.log_file}
> +  '';
> +in {

Perhaps you can double check the location of where I inserted this, before `options`?
