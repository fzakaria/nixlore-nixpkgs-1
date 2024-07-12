From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Fri, 12 Jul 2024 09:41:31 +0000
Message-ID: <325824.rc1675598309@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1673145135@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1673145135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1675598309
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -35,18 +35,36 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> +      if (( ''${#files[@]} == 0 )); then
> +        echo "Failed to find endpoint replacement string"
> +        exit 1
> +      fi
> +
> +      substituteInPlace "''${files[@]}" \
> +        --replace-fail NIXPKGS_BUILD_ENTE_PUBLIC_ENDPOINT "$NIXPKGS_BUILD_ENTE_PUBLIC_ENDPOINT"
> +    '';

I changed it back to just using an override. If the user chooses to set an override, it might take around ~2 minutes to build without cache. I reconsidered the alternative and think the simpler, more maintainable package is worth the small burden on a user specifically setting this.
