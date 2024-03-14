From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Thu, 14 Mar 2024 01:40:53 +0000
Message-ID: <293107.rc1524100502@nixpkgs.nixlore.dev>
In-Reply-To: <293107.rc1510579768@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.rc1510579768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1524100502
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-warn "pynvml>=11.0.0,<11.5" "pynvml~=11.5.0"
> +    substituteInPlace requirements.txt \
> +      --replace-warn "pynvml~=11.0.0" "pynvml~=11.5.0"
> +  '';
> +

I'm sorry, nixifying a source build from github isn't going to happen for a while. The build system in the original needs to be refactored and I need the project owners cooperation in that. (He's lovely and helpful, but quite busy.) So we'll have to live with a PIP-sourced build for now.

sourceProvenance is still fromSource, as the PIP package contains all the python and C sources. It just lacks the unit tests.
