From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 28 Aug 2024 09:36:21 +0000
Message-ID: <325630.rc1734339059@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675561286@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675561286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1734339059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      "-DOTB_BUILD_SAR=ON"
> +      "-DOTB_BUILD_Segmentation=ON"
> +      "-DOTB_BUILD_StereoProcessing=ON"
> +      "-DBUILD_TESTING=OFF"
> +    ];
> +
> +
> +    propagatedBuildInputs = [

Not sure how this will integrate with nix. First of all propagatedBuildInputs are merged into buildInputs, so we don't need anything in buildInputs that is already in propagatedBuildInputs.

The other things, we don't want to propagate things if possible. Are those modules build with nix? If so we should move things to passthru. If not, then we just keep this ugly workaround for now until we have something better.
