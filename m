From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition: fix remoting name
Date: Wed, 18 Jun 2025 23:50:53 +0000
Message-ID: <416736.rc2155730823@nixpkgs.nixlore.dev>
In-Reply-To: <416736.rc2155717159@nixpkgs.nixlore.dev>
References: <416736@nixpkgs.nixlore.dev> <416736.rc2155717159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416736#discussion_r2155730823
X-GitHub-Login: rhendric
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

It is. I put it here because that's where the rest of the `MOZ_APP_REMOTINGNAME`-setting code is. I initially had this sed apply to all of the branding files (before realizing that `aurora` was the only one with a matching entry), but I restricted it in order not to churn the other derivations unnecessarily. `extraPostPatch` would work just as well; I'll just have to put a little more detail in the comment about it, I think.
