From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Tue, 05 Mar 2024 00:06:05 +0000
Message-ID: <293107.rc1511961101@nixpkgs.nixlore.dev>
In-Reply-To: <293107.rc1510579768@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.rc1510579768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1511961101
X-GitHub-Login: bcdarwin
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

`eigen` is a well-known example of a header-only library (produces no object files); I'm sure there are plenty of others as well.
