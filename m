From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyocera-ecosys-3500-4500: init at 9.0
Date: Wed, 22 May 2024 16:44:47 +0000
Message-ID: <313244.rc1610322993@nixpkgs.nixlore.dev>
In-Reply-To: <313244.patch.f2790d475ac3@nixpkgs.nixlore.dev>
References: <313244@nixpkgs.nixlore.dev> <313244.patch.f2790d475ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313244#discussion_r1610322993
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +# Sets the default paper format: use "EU" for A4, or "Global" for Letter
> +, region ? "EU"
> +}:
> +
> +assert region == "Global" || region == "EU";
> +
> +let
> +  kyodialog_version_short = "9";

This can be computed from the other version number:
```suggestion
  kyodialog_version_short = lib.versions.major kyodialog_version_long;
```
