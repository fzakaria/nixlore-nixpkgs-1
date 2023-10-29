From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:20:12 +0000
Message-ID: <264087.rc1375408784@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375408784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +          "--port" (toString cfg.port)
> +          "--vendorid" (toString cfg.vendorId)
> +          "--fabricid" (toString cfg.fabricId)
> +          "--storage-path" "/var/lib/${cfg.storagePath}"
> +          "--log-level" "${cfg.logLevel}"
> +          "${escapeShellArgs cfg.extraArgs}"
> +        ]);
> +        TemporaryFileSystem = "/data:rw /var/lib:ro";

Can you explain the idea behind this?
