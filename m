From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osc-cli: init at 1.11.0
Date: Thu, 22 Feb 2024 21:30:40 +0000
Message-ID: <290058.rc1499958747@nixpkgs.nixlore.dev>
In-Reply-To: <290058.rc1499876013@nixpkgs.nixlore.dev>
References: <290058@nixpkgs.nixlore.dev> <290058.rc1499876013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290058#discussion_r1499958747
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osc-cli/package.nix b/pkgs/by-name/os/osc-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "osc-cli";
> +    rev = "v${version}";
> +    hash = "sha256-7WXy+1NHwFvYmyi5xGfWpq/mbVGJ3WkgP5WQd5pvcC0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel

`wheel` doesn’t seem to be needed, but without `setuptools` there is an error during build phase: `ModuleNotFoundError: No module named 'setuptools'`.
