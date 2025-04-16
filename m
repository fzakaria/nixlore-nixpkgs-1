From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homepage-dashboard: Set ALLOWED_HOSTS env var.
Date: Wed, 16 Apr 2025 14:57:43 +0000
Message-ID: <399179.rc2047127514@nixpkgs.nixlore.dev>
In-Reply-To: <399179.rc2046851097@nixpkgs.nixlore.dev>
References: <399179@nixpkgs.nixlore.dev> <399179.rc2046851097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399179#discussion_r2047127514
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -29,6 +28,16 @@ in
>          description = "Port for Homepage to bind to.";
>        };
>  
> +      allowedHosts = lib.mkOption {
> +        type = lib.types.str;
> +        description = ''

Personally, I'd prefer the default to match the upstream (based on the "principle of least surprise").

If not, we'll need to update the NixOS tests to set the option.
