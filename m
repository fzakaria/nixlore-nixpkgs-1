From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: init at 1.41, add module
Date: Tue, 29 Oct 2024 09:53:33 +0000
Message-ID: <342518.rc1820467690@nixpkgs.nixlore.dev>
In-Reply-To: <342518.rc1816912446@nixpkgs.nixlore.dev>
References: <342518@nixpkgs.nixlore.dev> <342518.rc1816912446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342518#discussion_r1820467690
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/open-web-calendar.nix b/nixos/modules/services/web-apps/open-web-calendar.nix
> @@ -0,0 +1,166 @@
> [...]
> +      let
> +        nixosSpec = calendarSettingsFormat.generate "nixos_specification.json" cfg.calendarSettings;
> +      in
> +      ''
> +        ${pkgs.yq}/bin/yq -s '.[0] * .[1]' open_web_calendar/default_specification.yml ${nixosSpec} > newspec.json
> +        mv newspec.json open_web_calendar/default_specification.yml
> +      '';
> +  });

Thanks again! I used this patch as is.
