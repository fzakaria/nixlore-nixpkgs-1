From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition: fix remoting name
Date: Wed, 18 Jun 2025 23:31:53 +0000
Message-ID: <416736.rc2155717159@nixpkgs.nixlore.dev>
In-Reply-To: <416736@nixpkgs.nixlore.dev>
References: <416736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416736#discussion_r2155717159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -339,6 +339,10 @@ buildStdenv.mkDerivation {
>      + lib.optionalString (lib.versionAtLeast version "134") ''
>        sed -i "s/icu-i18n/icu-uc &/" js/moz.configure
>      ''
> +    # This entry in the branding file will override our environment variable, if we let it.
> +    + lib.optionalString (branding == "browser/branding/aurora") ''
> +      sed -i '/^MOZ_APP_REMOTINGNAME=/d' browser/branding/aurora/configure.sh
> +    ''
>      + extraPostPatch;

Why here and not in `extraPostPatch`? This looks very devedition specific right now.
