From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] medfile: 4.1.1 -> 5.0.0, fix darwin build and refactoring
Date: Sun, 09 Jun 2024 23:58:38 +0000
Message-ID: <314081.rc1632436887@nixpkgs.nixlore.dev>
In-Reply-To: <314081.rc1623480944@nixpkgs.nixlore.dev>
References: <314081@nixpkgs.nixlore.dev> <314081.rc1623480944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314081#discussion_r1632436887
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

Oh, I totally missed the glob. That makes sense to not use --replace-fail
