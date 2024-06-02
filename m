From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] medfile: 4.1.1 -> 5.0.0, fix darwin build and refactoring
Date: Sun, 02 Jun 2024 17:24:40 +0000
Message-ID: <314081.rc1623586131@nixpkgs.nixlore.dev>
In-Reply-To: <314081.rc1623480944@nixpkgs.nixlore.dev>
References: <314081@nixpkgs.nixlore.dev> <314081.rc1623480944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314081#discussion_r1623586131
X-GitHub-Login: afh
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

Thanks for pointing this out, @SuperSandro2000, `--replace-warn` is likely the right choice here as `--replace-fail` would fail on files (notice the broad `tests/c/*.c` glob) that do not contain any of the necessary replacements.

I was a bit ~~lazy~~pragmatic in choosing a glob rather than a specific list of files to be replaced, because I thought maintaining that list on future [cw]ould be tedious.

If you see value in being more specific I'll happily make that change…
