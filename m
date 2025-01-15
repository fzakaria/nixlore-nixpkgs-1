From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Wed, 15 Jan 2025 21:59:05 +0000
Message-ID: <373576.rc1917389552@nixpkgs.nixlore.dev>
In-Reply-To: <373576.patch.203d5d954c6c@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.patch.203d5d954c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1917389552
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -356,41 +356,24 @@ let
> [...]
> +          inherit apiKeyFile;
> +        };
>        };
>        exporterTest = ''
>          wait_for_unit("sonarr.service")
>          wait_for_open_port(8989)
>          wait_for_unit("prometheus-exportarr-sonarr-exporter.service")
> +        wait_for_file("/var/lib/sonarr/.config/NzbDrone/config.xml")

Is it really necessary, given that we `wait_for_unit("sonarr.service")`?
