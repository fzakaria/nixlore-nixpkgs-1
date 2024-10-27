From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: expose package
Date: Sun, 27 Oct 2024 18:08:21 +0000
Message-ID: <347748.rc1818152549@nixpkgs.nixlore.dev>
In-Reply-To: <347748.patch.3e1702616341@nixpkgs.nixlore.dev>
References: <347748@nixpkgs.nixlore.dev> <347748.patch.3e1702616341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347748#discussion_r1818152549
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -81,14 +81,38 @@ in
> [...]
> +          extraPrefsFiles =
> +            old.extraPrefsFiles or [ ]
> +            ++ cfg.autoConfigFiles
> +            ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
> +          nativeMessagingHosts = old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages;
> +          cfg = (old.cfg or { }) // cfg.wrapperConfig;
> +        });
> +      '';

I think either in the `description` or instead or a repetition of the code (if I want the code, I look at the sources, no?) as `default`, there should be a prosa description of what the `finalPackage` is. E.g.:

> The input `.package` with `.autoConfig`, `.nativeMessagingHosts`, `.wrapperConfig`, etc, applied to it.
