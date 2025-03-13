From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Thu, 13 Mar 2025 16:03:06 +0000
Message-ID: <382551.rc1993849589@nixpkgs.nixlore.dev>
In-Reply-To: <382551.patch.81ce54444e21@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.patch.81ce54444e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1993849589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-textual-snapshot/default.nix b/pkgs/development/python-modules/pytest-textual-snapshot/default.nix
> @@ -16,21 +19,30 @@ buildPythonPackage rec {
> [...]
> +  # Let's avoid to have a random 'resources' folder in the PYTHONPATH.
> +  # Instead, we move this `resources` folder in `$out/share` (see postInstall below) and patch the
> +  # path in the script.
> +  postPatch = ''
> +    substituteInPlace pytest_textual_snapshot.py \
> +      --replace-fail \
> +        "this_file_path.parent" \
> +        "Path('$out/share/')"

```suggestion
        "Path('$out/share/pytest-textual-snapshot/')"
```
