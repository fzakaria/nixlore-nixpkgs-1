From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 14:22:47 +0000
Message-ID: <356882.rc1846675311@nixpkgs.nixlore.dev>
In-Reply-To: <356882.patch.3f66e7e71cf7@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.patch.3f66e7e71cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1846675311
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comicapi/default.nix b/pkgs/development/python-modules/comicapi/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  pythonRelaxDeps = [ "pycountry" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
> +
> +  disabledTests = [
> +    # AssertionError
> +    "test_copy_from_archive"

Is the assertion an invalid pre-condition? A known-failure that's reported upstream?
