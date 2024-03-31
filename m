From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant.custom-components.garmin_connect: init at unstable-2024-01-16
Date: Sun, 31 Mar 2024 17:16:55 +0000
Message-ID: <300507.rc1545745569@nixpkgs.nixlore.dev>
In-Reply-To: <300507.rc1545735411@nixpkgs.nixlore.dev>
References: <300507@nixpkgs.nixlore.dev> <300507.rc1545735411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300507#discussion_r1545745569
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "a12306d79d14d721b8a634820c529825250c736e";
> +    sha256 = "sha256-pcJ6y3Ntab7fb0tfvL2HZ78dFQBVdhOhqBhiD3gQac4=";
> +  };
> +
> +  patchPhase = ''
> +    # Patch the manifest to allow the newer versions of garminconnect in pkgs
> +    sed -i 's/garminconnect==0.2.12/garminconnect>=0.2.15/g' \
> +      custom_components/garmin_connect/manifest.json

See https://github.com/cyberjunky/home-assistant-garmin_connect/pull/155
