From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] medfile: 4.1.1 -> 5.0.0, fix darwin build and refactoring
Date: Sun, 02 Jun 2024 15:13:33 +0000
Message-ID: <314081.rc1623480944@nixpkgs.nixlore.dev>
In-Reply-To: <314081.patch.76810d17760c@nixpkgs.nixlore.dev>
References: <314081@nixpkgs.nixlore.dev> <314081.patch.76810d17760c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314081#discussion_r1623480944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/medfile/default.nix b/pkgs/development/libraries/medfile/default.nix
> @@ -1,19 +1,39 @@
> [...]
> +    substituteInPlace tests/c/*.c \
> +      --replace-quiet "_a" "_A" \
> +      --replace-quiet "_b" "_B"
> +    # Fix compiler errors in test files
> +    substituteInPlace tests/c/*.c \
> +      --replace-quiet "med_Bool" "med_bool" \
> +      --replace-quiet "med_Axis_type" "med_axis_type" \
> +      --replace-quiet "med_Access_mode" "med_access_mode"

Shouldn't those be warn or fail? The package might fail when those no longer match.
