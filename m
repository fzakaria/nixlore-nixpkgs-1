From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 02:02:16 +0000
Message-ID: <288443.rc1490278026@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1490278026
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +    ssl.key = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = mdDoc ''
> +        Path to the SSL key for Broadcast Box's HTTP server.
> +      '';
> +    };

I know that you're simply copying the name of the environment variables here but I feel like putting the SSL options in the namespace `https.` would make this a bit easier to understand. No requirement, though, just a thought since the naming comes from upstream.
