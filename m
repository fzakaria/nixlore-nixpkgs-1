From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:45:05 +0000
Message-ID: <286522.rc1478733477@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478646278@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478646278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478733477
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,263 @@
> [...]
> +      # kde.enableKwallet = true;
> +      kde = {};
> +      kde-fingerprint = lib.mkIf config.services.fprintd.enable { fprintAuth = true; };
> +      kde-smartcard = lib.mkIf config.security.pam.p11.enable { p11Auth = true; };
> +    };
> +
> +    programs.dconf.enable = true;
> +    programs.firefox.nativeMessagingHosts.packages = [kdePackages.plasma-browser-integration];

You mean p-b-i? I'm not sure, I haven't tested it, but if your PR works, you can add that.
