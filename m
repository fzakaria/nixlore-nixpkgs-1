From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyocera-ecosys-3500-4500: init at 9.0
Date: Wed, 22 May 2024 18:07:16 +0000
Message-ID: <313244.rc1610433393@nixpkgs.nixlore.dev>
In-Reply-To: <313244.rc1610322993@nixpkgs.nixlore.dev>
References: <313244@nixpkgs.nixlore.dev> <313244.rc1610322993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313244#discussion_r1610433393
X-GitHub-Login: me-and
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

Looking at the other Kyocera drivers, it seems the precedent is for them to use `9` here when the full version is `9.0`, and to use `9.1` when the full version is `9.1`. Given that, I'm inclined to leave this as is, and treat this as effectively an arbitrary string that'll need updating to a different arbitrary string for future releases, rather than implying it can be predictably computed.

That said, I don't have very strong feelings about this; I'm happy to make the change if that'd still be preferable.
