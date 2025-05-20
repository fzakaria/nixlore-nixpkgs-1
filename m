From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] station: 1.52.2 -> 3.3.0
Date: Tue, 20 May 2025 17:43:50 +0000
Message-ID: <408690.rc2098540375@nixpkgs.nixlore.dev>
In-Reply-To: <408690.patch.81705370cb59@nixpkgs.nixlore.dev>
References: <408690@nixpkgs.nixlore.dev> <408690.patch.81705370cb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408690#discussion_r2098540375
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/station/package.nix b/pkgs/by-name/st/station/package.nix
> @@ -1,43 +1,53 @@
> [...]
> +      version=$(curl -s https://api.github.com/repos/getstation/desktop-app/releases/latest | grep -oP '"tag_name": "\K(v?)(.*)(?=")' | sed 's/^v//')
> +      nix-update station --version "$version"
> +    '';
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/getstation/desktop-app/releases/tag/v${version}";
> +    description = "Open-source smart browser for busy people. A single place for all of your web applications.";

Description should be a single sentence and shouldn't end with a period.
