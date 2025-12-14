From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Sun, 14 Dec 2025 17:36:19 +0000
Message-ID: <403310.rc2617352573@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274898866@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274898866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2617352573
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      CoreCommand = "";
> +      GUIEnabled = 0;
> +      GUICommand = "";
> +    };
> +    HTTPDownload = {
> +      URL_1 = "";
> +    };
> +  };

I was able to achieve this, it's slightly uglier than before but at least now we don't have to hardcode the defaults value. Basically now in `preStart` the algorithm is:
- if the configuration file already exists:
  - it means that amuled has been started previously
  - overwrite only the settings configured through the NixOS options
  - start amuled
- if the configuration doesn't exist:
  - manually remove the `lastversion` file, this seems to be what `amuled` uses to detect if it has to re-generate the configuration file. Forcefully removing this file makes the process less flaky and it's useful if someone manually deletes the config file but leaves the other files in the configuration directory
  - start `amuled`, here it crashes because it misses a mandatory configuration...
  - ...but it generates the default configuration file
  - overwrite only the settings configured through the NixOS options
  - at this point amule is normally started as in the other case

A bit cumbersome but I don't believe there is a better way with our premises.
