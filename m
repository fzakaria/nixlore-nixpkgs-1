From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Tue, 19 Nov 2024 22:17:01 +0000
Message-ID: <357386.rc1849124952@nixpkgs.nixlore.dev>
In-Reply-To: <357386.rc1849119938@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev> <357386.rc1849119938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#discussion_r1849124952
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +        inherit vendorHash;
> +
> +        nativeBuildInputs = [ installShellFiles ];
> +
> +        # upstream strongly recommends disabling CGO
> +        # additionally dependencies have had issues when GCO was enabled that weren't caught upstream
> +        # https://github.com/open-telemetry/opentelemetry-collector/blob/main/CONTRIBUTING.md#using-cgo

side note: systemd journal ingestion seems to still work as the receiver shells out instead of liking against libsystemd, which would require CGO: https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/receiver/journaldreceiver
