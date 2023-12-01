From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vprof: init at 0.38
Date: Fri, 01 Dec 2023 14:15:42 +0000
Message-ID: <271419.rc1412155726@nixpkgs.nixlore.dev>
In-Reply-To: <271419.patch.ad773d71ed87@nixpkgs.nixlore.dev>
References: <271419@nixpkgs.nixlore.dev> <271419.patch.ad773d71ed87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271419#discussion_r1412155726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vprof/default.nix b/pkgs/development/python-modules/vprof/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      # So we add one manually
> +      ./add-version-to-ui-npm-package.patch
> +    ];
> +
> +    postPatch = ''
> +      # See comment on the patch above
> +      substituteInPlace package.json \
> +        --replace "@version@" "${version}"

Actually, I could do a simpler thing: hardcode the version to be `1.0` in the patch.
No need to add this useless substitution afterwards.
The version of the ui dependency has absolutely no impact.
