From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Tue, 04 Mar 2025 12:30:38 +0000
Message-ID: <384296.rc1979332264@nixpkgs.nixlore.dev>
In-Reply-To: <384296.rc1979151840@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev> <384296.rc1979151840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#discussion_r1979332264
X-GitHub-Login: Sigmanificient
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

> Does that means that no matter which platform this is going to be, both platforms will be evaluated?

The file is evaluated but not the inner derivation. Do you think it could cause an issue?
