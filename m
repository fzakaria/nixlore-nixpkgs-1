From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Thu, 13 Mar 2025 22:30:25 +0000
Message-ID: <384296.rc1994380814@nixpkgs.nixlore.dev>
In-Reply-To: <384296.rc1979151840@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev> <384296.rc1979151840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#discussion_r1994380814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -1,128 +1,44 @@
> [...]
> +    inherit pname version metaCommon;
> +
> +    hash = "sha256-ZxvuEVx9BmFukPMEPKeqXQNW38ExSpnRcSuHdw6j+CI=";
> +  };
> +in
> +(if stdenvNoCC.hostPlatform.isDarwin then x86_64-dmg else x86_64-zip).overrideAttrs (oldAttrs: {
> +  passthru = (oldAttrs.passthru or { }) // {
> +    inherit x86_64-zip x86_64-dmg;

But why do we need the packages in passthru here?
