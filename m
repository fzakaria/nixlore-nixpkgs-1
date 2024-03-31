From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Sun, 31 Mar 2024 18:45:49 +0000
Message-ID: <299624.rc1545772471@nixpkgs.nixlore.dev>
In-Reply-To: <299624.rc1545770089@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.rc1545770089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1545772471
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>    '';
>  
>    passthru.driverPath = "/lib/libfprint-2/tod-1";
> +  passthru.needsLibfprint_1_90 = true;  # https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

I'm not at all sure this is exhaustive: I only added this for the one driver you gave me an issue link for. I don't have hardware for the other drivers, and so cannot test them (the linked issue details a runtime error). Do you think that pinning the version for all drivers unless proven to work would be a better idea? Perhaps just for the proprietary ones? Interested in your thoughts.
