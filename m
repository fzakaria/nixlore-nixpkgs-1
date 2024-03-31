From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant.custom-components.garmin_connect: init at unstable-2024-01-16
Date: Sun, 31 Mar 2024 16:51:09 +0000
Message-ID: <300507.rc1545735391@nixpkgs.nixlore.dev>
In-Reply-To: <300507.patch.e8920b7fa665@nixpkgs.nixlore.dev>
References: <300507@nixpkgs.nixlore.dev> <300507.patch.e8920b7fa665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300507#discussion_r1545735391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sed -i 's/garminconnect==0.2.12/garminconnect>=0.2.15/g' \
> +      custom_components/garmin_connect/manifest.json
> +
> +    # Required for new version of hass
> +    # See: https://github.com/home-assistant/example-custom-config/issues/45
> +    sed -i \
> +      's/\(hass.config_entries.async\)_setup_platforms/await \1_forward_entry_setups/g' \
> +      custom_components/garmin_connect/__init__.py

Please submit that as a patch upstream and fetch it from there.
