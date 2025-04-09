From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: Unbreak on aarch64-linux
Date: Wed, 09 Apr 2025 07:52:20 +0000
Message-ID: <397088.rc2034716350@nixpkgs.nixlore.dev>
In-Reply-To: <397088.patch.544753ae2fed@nixpkgs.nixlore.dev>
References: <397088@nixpkgs.nixlore.dev> <397088.patch.544753ae2fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397088#discussion_r2034716350
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -30,7 +30,6 @@ let
>      homepage = "https://goauthentik.io/";
>      license = licenses.mit;
>      platforms = platforms.linux;
> -    broken = stdenvNoCC.hostPlatform.isAarch64;

Could you add `broken = stdenvNoCC.buildPlatform != stdenvNoCC.hostPlatform` while we are here?

It fails to pass along the correct compiler configuration: https://paste.fliegendewurst.eu/PkWbUa.log
