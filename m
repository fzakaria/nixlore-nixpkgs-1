From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:38:13 +0000
Message-ID: <264087.rc1452757425@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375408784@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375408784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452757425
X-GitHub-Login: leonm1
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

I have added comments to explain the filesystem setup. PTAL and let me know if there's anything I can clarify.
