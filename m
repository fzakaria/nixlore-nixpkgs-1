From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.4.0 -> 2.5.0
Date: Sun, 29 Jun 2025 20:09:12 +0000
Message-ID: <417413.rc2173898152@nixpkgs.nixlore.dev>
In-Reply-To: <417413.patch.f495eb597f27@nixpkgs.nixlore.dev>
References: <417413@nixpkgs.nixlore.dev> <417413.patch.f495eb597f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417413#discussion_r2173898152
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -24,6 +26,13 @@ let
>      escapeSystemdExecArgs
>      ;
>  
> +  finalPackage = cfg.package.overridePythonAttrs (oldAttrs: {
> +    dependencies =
> +      oldAttrs.dependencies
> +      # for transformer model support
> +      ++ optionals cfg.useTransformers oldAttrs.optional-dependencies.transformers;

`cfg.useTransformers` doesn't exist because that option is set per server
