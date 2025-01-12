From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 22:00:52 +0000
Message-ID: <370878.rc1912545901@nixpkgs.nixlore.dev>
In-Reply-To: <370878.rc1912533450@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.rc1912533450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912545901
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    openssl
> +  ];
> +
> +  NEXT_TELEMETRY_DISABLED = "1";
> +  YARN_ENABLE_TELEMETRY = "0";
> +
> +  FFMPEG_BIN = lib.getExe ffmpeg;
> +  PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines "schema-engine";

I moved them into an `environment` attrset which is used in both the configure phase and the wrapper script. Regarding your other review comment, escaping these values is probably not necessary right now, however in the future one might need to add more environment variables, so I figured it would be a good idea to add the escaping now, so we don't have to rely on `environment` to only contain already escaped values.
