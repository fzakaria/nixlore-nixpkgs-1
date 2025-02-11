From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher: use steam's FHS profile
Date: Tue, 11 Feb 2025 06:42:11 +0000
Message-ID: <381047.rc1950314620@nixpkgs.nixlore.dev>
In-Reply-To: <381047.patch.fc33393951c2@nixpkgs.nixlore.dev>
References: <381047@nixpkgs.nixlore.dev> <381047.patch.fc33393951c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381047#discussion_r1950314620
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -1,11 +1,20 @@
> [...]
>    buildFHSEnv,
>    lib,
> +  steam,
>    umu-launcher-unwrapped,
>    extraPkgs ? pkgs: [ ],
>    extraLibraries ? pkgs: [ ],
> +  extraProfile ? "", # string to append to profile
> +  extraEnv ? { }, # Environment variables to pass to Steam

We may want to clarify these comments a bit. Like "Shell script lines to append to the FHS environment's profile" and "Extra environment variables to set in the FHS environment" (I don't think this comment should point at that it's being passed to Steam).
