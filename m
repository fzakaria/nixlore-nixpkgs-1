From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dput-ng: Add missing dependency python3Packages.distro-info, install required configuration files
Date: Sat, 11 Oct 2025 00:13:12 +0000
Message-ID: <417346.rc2422302266@nixpkgs.nixlore.dev>
In-Reply-To: <417346.rc2418081736@nixpkgs.nixlore.dev>
References: <417346@nixpkgs.nixlore.dev> <417346.rc2418081736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417346#discussion_r2422302266
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace-fail /usr/share/distro-info ${distro-info-data}/share/distro-info
> +  '';
> +
> +  build-system = [ setuptools ];
> +  pypaBuildFlags = "python";
> +  nativeCheckInputs = [
> +    flake8
> +    pylint

Removed these, and added `rm distro_info_test/test_flake8.py distro_info_test/test_pylint.py`.
