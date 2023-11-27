From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Mon, 27 Nov 2023 10:48:15 +0000
Message-ID: <266868.rc1405973403@nixpkgs.nixlore.dev>
In-Reply-To: <266868.rc1405967290@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.rc1405967290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1405973403
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
> @@ -11,11 +11,22 @@ mkDerivation rec {
>      sha256 = "sha256-d7JZmGpjIvSN9l1nvKbBZjF0OR5L5frPTGHF/pNEqHE=";
>    };
>  
> +  patches = [
> +    # FIXME: Qt6 support, big patch series, remove after upstream release
> +    (fetchpatch {
> +      url = "https://gitlab.com/accounts-sso/signond/-/merge_requests/36.diff";

I'll just draft this again since it's not really in a mergeable state with all the unstable updates anyway.
