From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Sun, 23 Jun 2024 19:39:00 +0000
Message-ID: <322015.rc1650169695@nixpkgs.nixlore.dev>
In-Reply-To: <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev> <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#discussion_r1650169695
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildInputs = [ cyclonedds ];
> +
> +  pythonPath = [ rich-click ];
> +
> +  checkInputs = [
> +    pytest
> +    pytest-cov

As a distro we are not interested in coverage testing. Please remove coverage based test arguments from [here](https://github.com/eclipse-cyclonedds/cyclonedds-python/blob/master/pyproject.toml#L10).
