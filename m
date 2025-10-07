From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 20:04:12 +0000
Message-ID: <416436.rc2411763922@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408414021@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408414021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411763922
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "plasticscm-client-core-unwrapped";
> +  version = "11.0.16.9656";
> +
> +  src = fetchurl {
> +    url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-core_${finalAttrs.version}_amd64.deb";

Are there any guarantees that these are stable URLs? Or if they are even meant for user consumption?
I sourced these URLs straight from the official Debian repository: https://www.plasticscm.com/plasticrepo/stable/debian/Packages, which is once again sourced from the official documentation: https://docs.unity.com/ugs/en-us/manual/devops/manual/install-uvcs-on-linux#debian. On the other hand, I couldn't find the URLs used in the AUR package documented anywhere.
