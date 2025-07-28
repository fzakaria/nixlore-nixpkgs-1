From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-browser: init at 19.6.2
Date: Mon, 28 Jul 2025 06:23:48 +0000
Message-ID: <425503.rc2234831217@nixpkgs.nixlore.dev>
In-Reply-To: <425503.rc2234122555@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev> <425503.rc2234122555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503#discussion_r2234831217
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-browser/default.nix b/pkgs/development/python-modules/robotframework-browser/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    cat >> $out/lib/python3.13/site-packages/Browser/__init__.py <<EOF
> +    import os
> +    if not "PLAYWRIGHT_BROWSERS_PATH" in os.environ:
> +        os.environ["PLAYWRIGHT_BROWSERS_PATH"] = "${playwright-driver.browsers}"
> +    if not "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS" in os.environ:
> +        os.environ["PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"] = "true"
> +    EOF
> +  '';

Thanks. I guess it should be done in patch phase indeed. But why can't I use `cat` instead of patch? Seems like `cat` is more robust than a patch since the patch will fail when the init file changes.
