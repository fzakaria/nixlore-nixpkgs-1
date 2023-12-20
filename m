From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 18:38:06 +0000
Message-ID: <275281.rc1433059222@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432708286@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432708286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1433059222
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +          Manages the configuration files declaratively. For all the configuration
> +          options, see <https://jcorporation.github.io/myMPD/configuration/configuration-files>.
> +
> +          Each key represents the "File" column from the upstream configuration table, and the
> +          value is the content of that file.
> +
> +          The configuration is automatically written at service start-up, so it is
> +          possible to change their values after the first start of the service.

Yes, maybe I was not very clear, I'll ~~try to rephrase it~~ remove it.

The idea is that the upstream has a weird behaviour regarding the treatment of the initial configuration when you use environment variables:

> At the first start (if there is no config folder in the working folder) myMPD reads some environment variables and writes the configuration files.
> To change these settings afterwards, you must edit the files in the folder /var/lib/mympd/config/ and restart myMPD.

What I wanted to highlight is that the NixOS service does not care about that, it will always modify your configuration in `/var/lib/mympd/config`.
